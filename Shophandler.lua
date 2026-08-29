-- Discord name: _tom._._
-- Roblox username: Coder_Tom

-- Being used for HiddenDevs scripter application.

-- Services used throughout the time trial system
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local dataStoreService = game:GetService("DataStoreService")
local collectionService = game:GetService("CollectionService")
local tweenService = game:GetService("TweenService")

-- Get the course objects once so the rest of the script can reuse them
local course = workspace:WaitForChild("TimeTrial")
local startPart = course:WaitForChild("Start")
local finishPart = course:WaitForChild("Finish")
local checkpointFolder = course:WaitForChild("Checkpoints")

-- Reuse the RemoteEvent if it already exists, otherwise create it below
local remote = replicatedStorage:FindFirstChild("TimeTrialRemote")

-- A RemoteEvent lets the client request actions while the server stays in control
if not remote then
	remote = Instance.new("RemoteEvent")
	remote.Name = "TimeTrialRemote"
	remote.Parent = replicatedStorage
end

local bestTimesStore = dataStoreService:GetDataStore("TimeTrialBestTimesV1")

-- These values keep the trial forgiving for normal movement but reject obvious abuse
local minimumTime = 2
local checkpointRadius = 14
local finishRadius = 16
local maximumSpeed = 150
local sampleInterval = 0.2
local saveCooldown = 30

-- Tables hold the current course state and each player's active run
local checkpointParts = {}
local checkpointMap = {}
local activeRuns = {}
local playerConnections = {}
local pendingSaves = {}
local lastSaveTimes = {}

local timerMethods = {}

-- Metatable setup gives each timer access to the methods above
local timerMeta = {
	__index = timerMethods
}

function timerMethods.new(player)
	local self = {
		player = player,
		startTime = 0,
		lastSample = 0,
		lastPosition = nil,
		checkpointIndex = 0,
		checkpointTimes = {},
		running = false,
		finished = false
	}

	return setmetatable(self, timerMeta)
end

function timerMethods:start(position)
	self.startTime = os.clock()
	self.lastSample = self.startTime
	self.lastPosition = position
	self.checkpointIndex = 0
	self.checkpointTimes = {}
	self.running = true
	self.finished = false
end

function timerMethods:getElapsed()
	if not self.running then
		return 0
	end

	return os.clock() - self.startTime
end

function timerMethods:updatePosition(position)
	local currentTime = os.clock()
	local elapsed = currentTime - self.lastSample

	if elapsed <= 0 then
		return true
	end

	if self.lastPosition then
		local distance = (position - self.lastPosition).Magnitude
		local speed = distance / elapsed

		if speed > maximumSpeed then
			return false
		end
	end

	self.lastPosition = position
	self.lastSample = currentTime

	return true
end

function timerMethods:nextCheckpoint()
	self.checkpointIndex += 1
	self.checkpointTimes[self.checkpointIndex] = self:getElapsed()
end

function timerMethods:stop()
	self.running = false
	self.finished = true
	return os.clock() - self.startTime
end

-- Character helpers avoid repeating the same safety checks everywhere
local function getCharacter(player)
	local character = player.Character

	if not character then
		return nil
	end

	if not character.Parent then
		return nil
	end

	return character
end

local function getHumanoid(player)
	local character = getCharacter(player)

	if not character then
		return nil
	end

	return character:FindFirstChildOfClass("Humanoid")
end

local function getRoot(player)
	local character = getCharacter(player)

	if not character then
		return nil
	end

	local root = character:FindFirstChild("HumanoidRootPart")

	if root and root:IsA("BasePart") then
		return root
	end

	return nil
end

-- Y is ignored because checkpoints are treated as horizontal areas
local function getHorizontalDistance(firstPosition, secondPosition)
	local offset = firstPosition - secondPosition
	return Vector3.new(offset.X, 0, offset.Z).Magnitude
end

-- Radius checks make the trigger less dependent on exact Touched behaviour
local function isInsidePart(root, part, radius)
	return getHorizontalDistance(root.Position, part.Position) <= radius
end

-- Checkpoint numbers can come from attributes or the part name
local function getCheckpointNumber(part)
	local attribute = part:GetAttribute("CheckpointNumber")

	if typeof(attribute) == "number" then
		return attribute
	end

	return tonumber(part.Name)
end

local function -- Build the checkpoint list before players can begin using the course
loadCheckpoints()
	table.clear(checkpointParts)
	table.clear(checkpointMap)

	for _, child in ipairs(checkpointFolder:GetChildren()) do
		if child:IsA("BasePart") then
			table.insert(checkpointParts, child)
		end
	end

	for _, taggedPart in ipairs(collectionService:GetTagged("TimeTrialCheckpoint")) do
		if taggedPart:IsA("BasePart") then
			if taggedPart:IsDescendantOf(checkpointFolder) then
				if not table.find(checkpointParts, taggedPart) then
					table.insert(checkpointParts, taggedPart)
				end
			end
		end
	end

	table.sort(checkpointParts, function(first, second)
		local firstNumber = getCheckpointNumber(first) or math.huge
		local secondNumber = getCheckpointNumber(second) or math.huge
		return firstNumber < secondNumber
	end)

	for index, checkpoint in ipairs(checkpointParts) do
		local number = getCheckpointNumber(checkpoint) or index
		checkpoint:SetAttribute("CheckpointNumber", number)
		checkpointMap[number] = checkpoint
	end
end

-- Keeping this as a function means the course can change while the server is running
local function getTotalCheckpoints()
	return #checkpointParts
end

local function getExpectedCheckpoint(timer)
	return checkpointParts[timer.checkpointIndex + 1]
end

-- BestTime is exposed through leaderstats so it is easy to display in Roblox
local function createLeaderstats(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local bestTime = Instance.new("NumberValue")
	bestTime.Name = "BestTime"
	bestTime.Value = 0
	bestTime.Parent = leaderstats

	return bestTime
end

local function getBestTimeValue(player)
	local leaderstats = player:FindFirstChild("leaderstats")

	if not leaderstats then
		return nil
	end

	local bestTime = leaderstats:FindFirstChild("BestTime")

	if bestTime and bestTime:IsA("NumberValue") then
		return bestTime
	end

	return nil
end

local function loadPlayerTime(player)
	local bestTime = getBestTimeValue(player)

	if not bestTime then
		return
	end

	local success, result = pcall(function()
		return bestTimesStore:GetAsync(tostring(player.UserId))
	end)

	if success and typeof(result) == "number" then
		bestTime.Value = result
	end
end

local function savePlayerTime(player, value)
	if value <= 0 then
		return
	end

	local currentTime = os.clock()
	local lastSave = lastSaveTimes[player.UserId] or 0

	if currentTime - lastSave < saveCooldown then
		pendingSaves[player.UserId] = value
		return
	end

	lastSaveTimes[player.UserId] = currentTime

	task.spawn(function()
		pcall(function()
			bestTimesStore:UpdateAsync(tostring(player.UserId), function(oldValue)
				if typeof(oldValue) ~= "number" then
					return value
				end

				if value < oldValue then
					return value
				end

				return oldValue
			end)
		end)
	end)
end

-- All client updates go through one small wrapper for consistency
local function fireClient(player, eventName, data)
	remote:FireClient(player, eventName, data)
end

-- Resetting velocity prevents the player from carrying momentum into a new attempt
local function resetCharacter(player)
	local character = getCharacter(player)

	if not character then
		return
	end

	local root = getRoot(player)

	if not root then
		return
	end

	local spawnCFrame = startPart.CFrame + Vector3.new(0, 4, 0)
	character:PivotTo(spawnCFrame)
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
end

-- Removing the timer from activeRuns immediately makes the run inactive
local function stopRun(player, reason)
	local timer = activeRuns[player]

	if not timer then
		return
	end

	activeRuns[player] = nil

	if reason then
		fireClient(player, "runStopped", reason)
	end
end

-- The server creates the timer, so the client cannot choose its own start time
local function startRun(player)
	local root = getRoot(player)
	local humanoid = getHumanoid(player)

	if not root or not humanoid then
		return
	end

	if humanoid.Health <= 0 then
		return
	end

	local existingRun = activeRuns[player]

	if existingRun then
		return
	end

	local timer = timerMethods.new(player)
	timer:start(root.Position)
	activeRuns[player] = timer

	fireClient(player, "runStarted", {
		startTime = timer.startTime,
		checkpointCount = getTotalCheckpoints()
	})
end

-- Only the next checkpoint is accepted, preventing players from skipping sections
local function completeCheckpoint(player, timer, checkpoint)
	local expectedCheckpoint = getExpectedCheckpoint(timer)

	if expectedCheckpoint ~= checkpoint then
		return false
	end

	timer:nextCheckpoint()

	checkpoint:SetAttribute("LastPlayer", player.UserId)

	fireClient(player, "checkpointReached", {
		checkpoint = timer.checkpointIndex,
		total = getTotalCheckpoints(),
		elapsed = timer:getElapsed()
	})

	local originalCFrame = checkpoint.CFrame
	local highlightTween = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	local originalSize = checkpoint.Size

	local success, tween = pcall(function()
		return tweenService:Create(
			checkpoint,
			highlightTween,
			{
				Size = originalSize * 1.08
			}
		)
	end)

	if success and tween then
		tween:Play()

		tween.Completed:Once(function()
			if checkpoint.Parent then
				checkpoint.Size = originalSize
				checkpoint.CFrame = originalCFrame
			end
		end)
	end

	return true
end

-- Finishing is validated server-side before a time is accepted as a record
local function finishRun(player, timer)
	local elapsed = timer:getElapsed()

	if elapsed < minimumTime then
		stopRun(player, "invalidTime")
		resetCharacter(player)
		return
	end

	if timer.checkpointIndex < getTotalCheckpoints() then
		fireClient(player, "finishRejected", {
			requiredCheckpoint = timer.checkpointIndex + 1
		})
		return
	end

	local finalTime = timer:stop()
	activeRuns[player] = nil

	local bestTime = getBestTimeValue(player)
	local isNewBest = false

	if bestTime then
		if bestTime.Value == 0 or finalTime < bestTime.Value then
			bestTime.Value = finalTime
			isNewBest = true
			savePlayerTime(player, finalTime)
		end
	end

	fireClient(player, "runFinished", {
		time = finalTime,
		bestTime = bestTime and bestTime.Value or finalTime,
		newBest = isNewBest
	})
end

-- Touched gives us the character that entered the start area
local function handleStartTouched(hit)
	local character = hit.Parent

	if not character then
		return
	end

	local player = players:GetPlayerFromCharacter(character)

	if not player then
		return
	end

	startRun(player)
end

-- The finish trigger first finds the player and then validates their active run
local function handleFinishTouched(hit)
	local character = hit.Parent

	if not character then
		return
	end

	local player = players:GetPlayerFromCharacter(character)

	if not player then
		return
	end

	local timer = activeRuns[player]

	if not timer then
		return
	end

	local root = getRoot(player)

	if not root then
		return
	end

	if not isInsidePart(root, finishPart, finishRadius) then
		return
	end

	finishRun(player, timer)
end

-- Each checkpoint uses the same handler so the validation stays in one place
local function handleCheckpointTouched(checkpoint, hit)
	local character = hit.Parent

	if not character then
		return
	end

	local player = players:GetPlayerFromCharacter(character)

	if not player then
		return
	end

	local timer = activeRuns[player]

	if not timer then
		return
	end

	local root = getRoot(player)

	if not root then
		return
	end

	if not isInsidePart(root, checkpoint, checkpointRadius) then
		return
	end

	completeCheckpoint(player, timer, checkpoint)
end

local function connectCheckpoint(checkpoint)
	if not checkpoint:IsA("BasePart") then
		return
	end

	checkpoint.Touched:Connect(function(hit)
		handleCheckpointTouched(checkpoint, hit)
	end)
end

local function setupCheckpointConnections()
	for _, checkpoint in ipairs(checkpointParts) do
		connectCheckpoint(checkpoint)
	end
end

-- This is the main server-side movement validation for an active attempt
local function validateRun(player, timer)
	if not timer.running then
		return false
	end

	local root = getRoot(player)

	if not root then
		return false
	end

	if root.AssemblyLinearVelocity.Magnitude > maximumSpeed then
		return false
	end

	if not timer:updatePosition(root.Position) then
		return false
	end

	return true
end

-- Every active player is checked independently so one bad run does not affect others
local function updateRuns()
	for player, timer in pairs(activeRuns) do
		if not player.Parent then
			activeRuns[player] = nil
			continue
		end

		local humanoid = getHumanoid(player)

		if not humanoid or humanoid.Health <= 0 then
			stopRun(player, "died")
			continue
		end

		if not validateRun(player, timer) then
			stopRun(player, "invalidMovement")
			resetCharacter(player)
			continue
		end

		local elapsed = timer:getElapsed()

		fireClient(player, "timerUpdate", {
			elapsed = elapsed,
			checkpoint = timer.checkpointIndex,
			total = getTotalCheckpoints()
		})
	end
end

-- Never trust the action or data sent by a client; only known actions are handled
local function handleRemote(player, action, data)
	if typeof(action) ~= "string" then
		return
	end

	if action == "requestStart" then
		startRun(player)
		return
	end

	if action == "requestReset" then
		stopRun(player, "reset")
		resetCharacter(player)
		return
	end

	if action == "requestStatus" then
		local timer = activeRuns[player]

		if timer then
			fireClient(player, "status", {
				running = true,
				elapsed = timer:getElapsed(),
				checkpoint = timer.checkpointIndex,
				total = getTotalCheckpoints()
			})
		else
			local bestTime = getBestTimeValue(player)

			fireClient(player, "status", {
				running = false,
				elapsed = 0,
				checkpoint = 0,
				total = getTotalCheckpoints(),
				bestTime = bestTime and bestTime.Value or 0
			})
		end
	end
end

-- Player setup creates stats, watches respawns and starts loading saved data
local function setupPlayer(player)
	createLeaderstats(player)

	local characterConnection = player.CharacterAdded:Connect(function()
		stopRun(player, "respawn")

		task.wait(0.5)

		local root = getRoot(player)

		if root then
			root:SetNetworkOwner(player)
		end
	end)

	local ancestryConnection = player.AncestryChanged:Connect(function(_, parent)
		if not parent then
			stopRun(player, "left")
		end
	end)

	playerConnections[player] = {
		characterConnection,
		ancestryConnection
	}

	task.spawn(function()
		loadPlayerTime(player)
	end)
end

-- Disconnect player-specific events and remove temporary state when they leave
local function cleanupPlayer(player)
	stopRun(player)

	local connections = playerConnections[player]

	if connections then
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
	end

	playerConnections[player] = nil
	lastSaveTimes[player.UserId] = nil
	pendingSaves[player.UserId] = nil
end

loadCheckpoints()
setupCheckpointConnections()

startPart.Touched:Connect(handleStartTouched)
finishPart.Touched:Connect(handleFinishTouched)

remote.OnServerEvent:Connect(handleRemote)

-- Handle both new players and players who were already present when the script started
players.PlayerAdded:Connect(setupPlayer)
players.PlayerRemoving:Connect(cleanupPlayer)

for _, player in ipairs(players:GetPlayers()) do
	task.spawn(setupPlayer, player)
end

-- Regular validation loop keeps the timer responsive without checking every frame

task.spawn(function()
	while true do
		task.wait(sampleInterval)
		updateRuns()
	end
end)

-- Retry delayed saves after the per-player save cooldown has passed

task.spawn(function()
	while true do
		task.wait(AUTOSAVE_INTERVAL)

		for player, value in pairs(pendingSaves) do
			if player.Parent then
				pendingSaves[player] = nil
				savePlayerTime(player, value)
			else
				pendingSaves[player] = nil
			end
		end
	end
end)

-- Rebuild the ordered list if checkpoints are added during runtime
checkpointFolder.ChildAdded:Connect(function(child)
	if child:IsA("BasePart") then
		loadCheckpoints()
		connectCheckpoint(child)
	end
end)

checkpointFolder.ChildRemoved:Connect(function(child)
	if child:IsA("BasePart") then
		loadCheckpoints()
	end
end)

collectionService:GetInstanceAddedSignal("TimeTrialCheckpoint"):Connect(function(instance)
	if instance:IsA("BasePart") and instance:IsDescendantOf(checkpointFolder) then
		loadCheckpoints()
		connectCheckpoint(instance)
	end
end)

-- Heartbeat provides an additional immediate speed check between normal samples
runService.Heartbeat:Connect(function(deltaTime)
	for player, timer in pairs(activeRuns) do
		if timer.running then
			local root = getRoot(player)

			if root then
				local velocity = root.AssemblyLinearVelocity

				if velocity.Magnitude > maximumSpeed then
					stopRun(player, "speed")
					resetCharacter(player)
				end
			end
		end
	end
end)

-- Give pending server work a short window when the server is shutting down
game:BindToClose(function()
	for player, timer in pairs(activeRuns) do
		if timer.running then
			pendingSaves[player.UserId] = nil
		end
	end

	task.wait(2)
end)