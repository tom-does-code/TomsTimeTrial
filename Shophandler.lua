-- Discord name: _tom._._ Roblox username: Coder_Tom

-- Being used for HiddenDevs scripter application.

-- Services used throughout the time trial system
local players = game:GetService("Players") -- player joining, leaving and character lookups
local runService = game:GetService("RunService") -- Heartbeat for the per frame speed check
local replicatedStorage = game:GetService("ReplicatedStorage") -- shared folder the RemoteEvent lives in
local dataStoreService = game:GetService("DataStoreService") -- saving best times between sessions
local collectionService = game:GetService("CollectionService") -- lets checkpoints be found by tag as well as by parent
local tweenService = game:GetService("TweenService") -- small visual pop when a checkpoint is hit

-- Get the course objects once so the rest of the script can reuse them
local course = workspace:WaitForChild("TimeTrial") -- top level model holding the whole course
local startPart = course:WaitForChild("Start") -- touching this opens a run
local finishPart = course:WaitForChild("Finish") -- touching this ends a run
local checkpointFolder = course:WaitForChild("Checkpoints") -- every checkpoint part sits in here

-- Reuse the RemoteEvent if it already exists, otherwise create it below
local remote = replicatedStorage:FindFirstChild("TimeTrialRemote")

-- A RemoteEvent lets the client request actions while the server stays in control
if not remote then
	remote = Instance.new("RemoteEvent")
	remote.Name = "TimeTrialRemote" -- the client looks it up by this exact name
	remote.Parent = replicatedStorage
end

-- Version suffix on the key means the data format can change later without wiping old saves
local bestTimesStore = dataStoreService:GetDataStore("TimeTrialBestTimesV1")

-- These values keep the trial forgiving for normal movement but reject obvious abuse
local minimumTime = 2 -- seconds, anything quicker than this is not a real run
local checkpointRadius = 14 -- studs, how close the root has to be to count as a hit
local finishRadius = 16 -- slightly larger so the finish is not fiddly
local maximumSpeed = 150 -- studs per second, above this the run gets thrown out
local sampleInterval = 0.2 -- seconds between full validation passes
local saveCooldown = 30 -- seconds a player must wait between datastore writes

-- Tables hold the current course state and each player's active run
local checkpointParts = {} -- ordered list, index 1 is the first checkpoint
local checkpointMap = {} -- checkpoint number to part, for direct lookups
local activeRuns = {} -- keyed by Player, holds the live timer object
local playerConnections = {} -- keyed by Player, so events can be disconnected on leave
local pendingSaves = {} -- best times waiting for the cooldown to clear
local lastSaveTimes = {} -- keyed by UserId, when that player last wrote to the store

-- Every method a run timer needs lives in this table
local timerMethods = {}

-- Metatable setup gives each timer access to the methods above
local timerMeta = {
	__index = timerMethods -- missing keys fall back to timerMethods
}

-- Builds a fresh timer for one player, nothing runs until start is called
function timerMethods.new(player)
	local self = {
		player = player, -- who this timer belongs to
		startTime = 0, -- os.clock value when the run opened
		lastSample = 0, -- os.clock value of the last position check
		lastPosition = nil, -- previous root position, used to work out speed
		checkpointIndex = 0, -- how many checkpoints have been cleared so far
		checkpointTimes = {}, -- split time for each checkpoint
		running = false, -- true while the run is live
		finished = false -- true once the finish line was reached properly
	}

	return setmetatable(self, timerMeta) -- attach the methods and hand it back
end

-- Begins the run and clears anything left over from a previous attempt
function timerMethods:start(position)
	self.startTime = os.clock() -- the one and only source of truth for the time
	self.lastSample = self.startTime -- first sample is the moment we started
	self.lastPosition = position -- where the player was standing at the start
	self.checkpointIndex = 0 -- back to no checkpoints cleared
	self.checkpointTimes = {} -- drop the old splits
	self.running = true
	self.finished = false
end

-- Current run time in seconds, returns 0 when there is no live run
function timerMethods:getElapsed()
	if not self.running then
		return 0 -- nothing running so there is no time to report
	end

	return os.clock() - self.startTime
end

-- Works out speed since the last sample and returns false if it looks like teleporting
function timerMethods:updatePosition(position)
	local currentTime = os.clock()
	local elapsed = currentTime - self.lastSample -- time since the previous sample

	-- No time has passed so there is nothing useful to measure
	if elapsed <= 0 then
		return true
	end

	if self.lastPosition then
		local distance = (position - self.lastPosition).Magnitude -- how far they moved
		local speed = distance / elapsed -- studs per second over that gap

		if speed > maximumSpeed then
			return false -- caller treats this as a failed run
		end
	end

	self.lastPosition = position -- store for the next comparison
	self.lastSample = currentTime

	return true
end

-- Moves the run on by one checkpoint and records the split time
function timerMethods:nextCheckpoint()
	self.checkpointIndex += 1
	self.checkpointTimes[self.checkpointIndex] = self:getElapsed() -- split for this checkpoint
end

-- Ends the run and hands back the final time
function timerMethods:stop()
	self.running = false
	self.finished = true
	return os.clock() - self.startTime -- read directly, getElapsed would return 0 now
end

-- Character helpers avoid repeating the same safety checks everywhere
local function getCharacter(player)
	local character = player.Character

	if not character then
		return nil -- not spawned in yet
	end

	if not character.Parent then
		return nil -- already being removed from the workspace
	end

	return character
end

-- Humanoid lookup, mainly used for the health check
local function getHumanoid(player)
	local character = getCharacter(player)

	if not character then
		return nil
	end

	return character:FindFirstChildOfClass("Humanoid") -- by class in case it gets renamed
end

-- Root part lookup, this is the position everything else is measured from
local function getRoot(player)
	local character = getCharacter(player)

	if not character then
		return nil
	end

	local root = character:FindFirstChild("HumanoidRootPart")

	if root and root:IsA("BasePart") then
		return root -- type checked so .Position is always safe
	end

	return nil
end

-- Y is ignored because checkpoints are treated as horizontal areas
local function getHorizontalDistance(firstPosition, secondPosition)
	local offset = firstPosition - secondPosition
	return Vector3.new(offset.X, 0, offset.Z).Magnitude -- height difference does not matter
end

-- Radius checks make the trigger less dependent on exact Touched behaviour
local function isInsidePart(root, part, radius)
	return getHorizontalDistance(root.Position, part.Position) <= radius
end

-- Checkpoint numbers can come from attributes or the part name
local function getCheckpointNumber(part)
	local attribute = part:GetAttribute("CheckpointNumber") -- attribute wins if it is set

	if typeof(attribute) == "number" then
		return attribute
	end

	return tonumber(part.Name) -- falls back to the name, nil if it is not a number
end

-- Picks up parts in the folder and anything tagged, then sorts them into run order
local function -- Build the checkpoint list before players can begin using the course
loadCheckpoints()
	table.clear(checkpointParts) -- clear rather than reassign so other references stay valid
	table.clear(checkpointMap)

	-- Anything sitting directly in the folder counts as a checkpoint
	for _, child in ipairs(checkpointFolder:GetChildren()) do
		if child:IsA("BasePart") then
			table.insert(checkpointParts, child)
		end
	end

	-- Tagged parts get added too, as long as they live under the folder
	for _, taggedPart in ipairs(collectionService:GetTagged("TimeTrialCheckpoint")) do
		if taggedPart:IsA("BasePart") then
			if taggedPart:IsDescendantOf(checkpointFolder) then
				if not table.find(checkpointParts, taggedPart) then -- avoids adding it twice
					table.insert(checkpointParts, taggedPart)
				end
			end
		end
	end

	-- Sort into the order players run them
	table.sort(checkpointParts, function(first, second)
		local firstNumber = getCheckpointNumber(first) or math.huge -- unnumbered parts sink to the end
		local secondNumber = getCheckpointNumber(second) or math.huge
		return firstNumber < secondNumber
	end)

	-- Write the number back so it stays stable, and fill the lookup table
	for index, checkpoint in ipairs(checkpointParts) do
		local number = getCheckpointNumber(checkpoint) or index -- fall back to list position
		checkpoint:SetAttribute("CheckpointNumber", number)
		checkpointMap[number] = checkpoint
	end
end

-- Keeping this as a function means the course can change while the server is running
local function getTotalCheckpoints()
	return #checkpointParts
end

-- The only checkpoint this run is allowed to hit next
local function getExpectedCheckpoint(timer)
	return checkpointParts[timer.checkpointIndex + 1] -- nil once they are all cleared
end

-- BestTime is exposed through leaderstats so it is easy to display in Roblox
local function createLeaderstats(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats" -- Roblox only reads it under this exact name
	leaderstats.Parent = player

	local bestTime = Instance.new("NumberValue")
	bestTime.Name = "BestTime"
	bestTime.Value = 0 -- 0 means no time set yet
	bestTime.Parent = leaderstats

	return bestTime
end

-- Safe way to grab the BestTime value, returns nil if the player is mid leave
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

-- Pulls the saved best time on join, a failed request just leaves the value at 0
local function loadPlayerTime(player)
	local bestTime = getBestTimeValue(player)

	if not bestTime then
		return -- player left before this ran
	end

	-- pcall because datastore requests can throw on failure
	local success, result = pcall(function()
		return bestTimesStore:GetAsync(tostring(player.UserId))
	end)

	if success and typeof(result) == "number" then -- type check guards against corrupt data
		bestTime.Value = result
	end
end

-- Saves a new best time, or queues it if this player saved too recently
local function savePlayerTime(player, value)
	if value <= 0 then
		return -- nothing worth saving
	end

	local currentTime = os.clock()
	local lastSave = lastSaveTimes[player.UserId] or 0 -- never saved before means 0

	-- Too soon, park it and let the retry loop deal with it
	if currentTime - lastSave < saveCooldown then
		pendingSaves[player.UserId] = value
		return
	end

	lastSaveTimes[player.UserId] = currentTime -- stamped before the request so retries respect it

	-- Spawned so the finish logic does not wait on the network
	task.spawn(function()
		pcall(function()
			-- UpdateAsync so two servers cannot overwrite each other with a worse time
			bestTimesStore:UpdateAsync(tostring(player.UserId), function(oldValue)
				if typeof(oldValue) ~= "number" then
					return value -- no valid old value, so take the new one
				end

				if value < oldValue then
					return value -- lower time is better
				end

				return oldValue -- keep what was already there
			end)
		end)
	end)
end

-- All client updates go through one small wrapper for consistency
local function fireClient(player, eventName, data)
	remote:FireClient(player, eventName, data) -- client switches on eventName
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

	local spawnCFrame = startPart.CFrame + Vector3.new(0, 4, 0) -- lifted so they do not clip into the part
	character:PivotTo(spawnCFrame) -- moves the whole character, not just the root
	root.AssemblyLinearVelocity = Vector3.zero -- kill any leftover speed
	root.AssemblyAngularVelocity = Vector3.zero -- and any spin
end

-- Removing the timer from activeRuns immediately makes the run inactive
local function stopRun(player, reason)
	local timer = activeRuns[player]

	if not timer then
		return -- nothing to stop
	end

	activeRuns[player] = nil -- run is dead from this point on

	if reason then
		fireClient(player, "runStopped", reason) -- optional, only so the client can show a message
	end
end

-- The server creates the timer, so the client cannot choose its own start time
local function startRun(player)
	local root = getRoot(player)
	local humanoid = getHumanoid(player)

	if not root or not humanoid then
		return -- character is not ready
	end

	if humanoid.Health <= 0 then
		return -- dead players cannot open a run
	end

	local existingRun = activeRuns[player]

	if existingRun then
		return -- already running, ignore instead of resetting their progress
	end

	local timer = timerMethods.new(player)
	timer:start(root.Position) -- clock starts here, on the server
	activeRuns[player] = timer

	fireClient(player, "runStarted", {
		startTime = timer.startTime,
		checkpointCount = getTotalCheckpoints() -- so the client can show progress out of total
	})
end

-- Only the next checkpoint is accepted, preventing players from skipping sections
local function completeCheckpoint(player, timer, checkpoint)
	local expectedCheckpoint = getExpectedCheckpoint(timer)

	if expectedCheckpoint ~= checkpoint then
		return false -- wrong checkpoint, nothing happens at all
	end

	timer:nextCheckpoint() -- bump the index and store the split

	checkpoint:SetAttribute("LastPlayer", player.UserId) -- handy for debugging and displays

	fireClient(player, "checkpointReached", {
		checkpoint = timer.checkpointIndex,
		total = getTotalCheckpoints(),
		elapsed = timer:getElapsed()
	})

	-- Small pop on the part so the hit feels confirmed
	local originalCFrame = checkpoint.CFrame -- stored so it can be put back after
	local highlightTween = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	local originalSize = checkpoint.Size

	-- pcall in case the part is destroyed between the check and the tween
	local success, tween = pcall(function()
		return tweenService:Create(
			checkpoint,
			highlightTween,
			{
				Size = originalSize * 1.08 -- 8 percent bigger, subtle on purpose
			}
		)
	end)

	if success and tween then
		tween:Play()

		-- Once so the connection cleans itself up
		tween.Completed:Once(function()
			if checkpoint.Parent then -- only restore if the part still exists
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
		stopRun(player, "invalidTime") -- faster than humanly possible, bin it
		resetCharacter(player)
		return
	end

	if timer.checkpointIndex < getTotalCheckpoints() then
		-- Missed checkpoints, run stays alive so they can go back for them
		fireClient(player, "finishRejected", {
			requiredCheckpoint = timer.checkpointIndex + 1
		})
		return
	end

	local finalTime = timer:stop() -- closes the timer and returns the time
	activeRuns[player] = nil

	local bestTime = getBestTimeValue(player)
	local isNewBest = false

	if bestTime then
		if bestTime.Value == 0 or finalTime < bestTime.Value then -- 0 means first ever run
			bestTime.Value = finalTime -- leaderstats update straight away
			isNewBest = true
			savePlayerTime(player, finalTime) -- only touch the datastore on an actual improvement
		end
	end

	fireClient(player, "runFinished", {
		time = finalTime,
		bestTime = bestTime and bestTime.Value or finalTime, -- fall back if leaderstats went missing
		newBest = isNewBest
	})
end

-- Touched gives us the character that entered the start area
local function handleStartTouched(hit)
	local character = hit.Parent -- hit is a limb, the character is its parent

	if not character then
		return
	end

	local player = players:GetPlayerFromCharacter(character)

	if not player then
		return -- some random part touched the trigger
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
		return -- they wandered over the finish without starting
	end

	local root = getRoot(player)

	if not root then
		return
	end

	if not isInsidePart(root, finishPart, finishRadius) then
		return -- a stray limb triggered Touched from too far away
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
		return -- checkpoints do nothing outside a run
	end

	local root = getRoot(player)

	if not root then
		return
	end

	if not isInsidePart(root, checkpoint, checkpointRadius) then
		return -- same distance guard as the finish line
	end

	completeCheckpoint(player, timer, checkpoint)
end

-- Wires up one checkpoint, the closure carries which part was hit
local function connectCheckpoint(checkpoint)
	if not checkpoint:IsA("BasePart") then
		return -- models and folders cannot fire Touched
	end

	checkpoint.Touched:Connect(function(hit)
		handleCheckpointTouched(checkpoint, hit)
	end)
end

-- Connects everything found on the first load
local function setupCheckpointConnections()
	for _, checkpoint in ipairs(checkpointParts) do
		connectCheckpoint(checkpoint)
	end
end

-- This is the main server-side movement validation for an active attempt
local function validateRun(player, timer)
	if not timer.running then
		return false -- already stopped somewhere else
	end

	local root = getRoot(player)

	if not root then
		return false -- respawning or leaving
	end

	if root.AssemblyLinearVelocity.Magnitude > maximumSpeed then
		return false -- straight velocity read, catches most speed exploits
	end

	if not timer:updatePosition(root.Position) then
		return false -- distance based check, catches teleports velocity would miss
	end

	return true
end

-- Every active player is checked independently so one bad run does not affect others
local function updateRuns()
	for player, timer in pairs(activeRuns) do
		if not player.Parent then
			activeRuns[player] = nil -- player already left, drop it quietly
			continue
		end

		local humanoid = getHumanoid(player)

		if not humanoid or humanoid.Health <= 0 then
			stopRun(player, "died") -- dying ends the attempt
			continue
		end

		if not validateRun(player, timer) then
			stopRun(player, "invalidMovement")
			resetCharacter(player) -- put them back at the start
			continue
		end

		local elapsed = timer:getElapsed()

		-- Client gets the authoritative time so its own display cannot drift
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
		return -- client sent junk
	end

	if action == "requestStart" then
		startRun(player) -- the server still decides if it is allowed
		return
	end

	if action == "requestReset" then
		stopRun(player, "reset")
		resetCharacter(player)
		return
	end

	-- Used when a client rejoins or its UI reloads and needs to resync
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

			-- No run in progress, so send the best time instead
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

	-- A respawn always kills the run, you cannot die and keep your time
	local characterConnection = player.CharacterAdded:Connect(function()
		stopRun(player, "respawn")

		task.wait(0.5) -- give the character time to fully load in

		local root = getRoot(player)

		if root then
			root:SetNetworkOwner(player) -- keeps their movement smooth on their own client
		end
	end)

	-- Catches the player being pulled out of the game tree
	local ancestryConnection = player.AncestryChanged:Connect(function(_, parent)
		if not parent then
			stopRun(player, "left")
		end
	end)

	-- Stored so cleanup can disconnect them later
	playerConnections[player] = {
		characterConnection,
		ancestryConnection
	}

	-- Spawned so a slow datastore call does not hold up the join
	task.spawn(function()
		loadPlayerTime(player)
	end)
end

-- Disconnect player-specific events and remove temporary state when they leave
local function cleanupPlayer(player)
	stopRun(player) -- no reason given, they are gone so nothing can be sent

	local connections = playerConnections[player]

	if connections then
		for _, connection in ipairs(connections) do
			connection:Disconnect() -- otherwise these leak for the life of the server
		end
	end

	playerConnections[player] = nil
	lastSaveTimes[player.UserId] = nil
	pendingSaves[player.UserId] = nil
end

-- Startup, build the course before anything can use it
loadCheckpoints()
setupCheckpointConnections()

startPart.Touched:Connect(handleStartTouched)
finishPart.Touched:Connect(handleFinishTouched)

remote.OnServerEvent:Connect(handleRemote) -- single entry point for all client requests

-- Handle both new players and players who were already present when the script started
players.PlayerAdded:Connect(setupPlayer)
players.PlayerRemoving:Connect(cleanupPlayer)

-- Covers a live update or a studio playtest where players exist before this runs
for _, player in ipairs(players:GetPlayers()) do
	task.spawn(setupPlayer, player)
end

-- Regular validation loop keeps the timer responsive without checking every frame

task.spawn(function()
	while true do
		task.wait(sampleInterval) -- five passes a second
		updateRuns()
	end
end)

-- Retry delayed saves after the per-player save cooldown has passed

task.spawn(function()
	while true do
		task.wait(AUTOSAVE_INTERVAL)

		for player, value in pairs(pendingSaves) do
			if player.Parent then
				pendingSaves[player] = nil -- cleared first, savePlayerTime requeues if still too soon
				savePlayerTime(player, value)
			else
				pendingSaves[player] = nil -- player is gone, nothing to save to
			end
		end
	end
end)

-- Rebuild the ordered list if checkpoints are added during runtime
checkpointFolder.ChildAdded:Connect(function(child)
	if child:IsA("BasePart") then
		loadCheckpoints() -- resorts everything so the order stays right
		connectCheckpoint(child) -- and hook up the new part
	end
end)

-- Removing one only needs a rebuild, the connection dies with the part
checkpointFolder.ChildRemoved:Connect(function(child)
	if child:IsA("BasePart") then
		loadCheckpoints()
	end
end)

-- Same again for parts that get tagged after the server started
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
					stopRun(player, "speed") -- caught instantly instead of up to 0.2s later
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

	task.wait(2) -- holds the shutdown open so spawned save threads can finish
end)