local repStor = game:GetService("ReplicatedStorage")
local enableTimer = repStor:WaitForChild("TimerConfigs"):WaitForChild("EnableTimer")

local Timer = repStor:WaitForChild("TimerConfigs"):WaitForChild("Timer")
local rewardPlayer = repStor:WaitForChild("TimerConfigs"):WaitForChild("RewardPlayer")

local db = false


local player = game.Players.LocalPlayer
local timeModule = require(repStor:WaitForChild("TimerConfigs"):WaitForChild("Configs"))

local levelUpSound = script.Parent:WaitForChild("LevelUnlock")
local antiDeath = workspace:WaitForChild("AntiDeath")
local sendBackWall = workspace:WaitForChild("SendBackWall")

local stage1Configs = timeModule.StageTimes.Stage1
local stage2Configs = timeModule.StageTimes.Stage2
local stage3Configs = timeModule.StageTimes.Stage3
local stage4Configs = timeModule.StageTimes.Stage4 
local stage5Configs = timeModule.StageTimes.Stage5
local stage6Configs = timeModule.StageTimes.Stage6
local stage7Configs = timeModule.StageTimes.Stage7
local hardmodeConfigs = timeModule.StageTimes.Hardmode


local stageDoors = {
	workspace:WaitForChild("Stage1Door").touchPart,
	workspace:WaitForChild("Stage2Door").touchPart,
	workspace:WaitForChild("Stage3Door").touchPart,
	workspace:WaitForChild("Stage4Door").touchPart,
	workspace:WaitForChild("Stage5Door").touchPart,
	workspace:WaitForChild("Stage6Door").touchPart,
	workspace:WaitForChild("Stage7Door").touchPart,
	workspace:WaitForChild("HardmodeDoor").touchPart
}

local stageEnds = {
	workspace.StageEnd1,
	workspace.StageEnd2,
	workspace.StageEnd3,
	workspace.StageEnd4,
	workspace.StageEnd5,
	workspace.StageEnd6,
	workspace.StageEnd7,
	workspace.StageEndHardmode
}

local timeLeft1 = stage1Configs.TimeLimit 
local timeLeft2 = stage2Configs.TimeLimit 
local timeLeft3 = stage3Configs.TimeLimit 
local timeLeft4 = stage4Configs.TimeLimit 
local timeLeft5 = stage5Configs.TimeLimit
local timeLeft6 = stage6Configs.TimeLimit
local timeLeft7 = stage7Configs.TimeLimit
local timeLeftHardmode = hardmodeConfigs.TimeLimit


local inProgress1 = false
local inProgress2 = false
local inProgress3 = false
local inProgress4 = false
local inProgress5 = false
local inProgress6 = false
local inProgress7 = false
local inProgressHardmode = false


local function invokeClientFail(ui)
	ui.TextLabel.Text = "Fail"
	player.Character.HumanoidRootPart.CFrame = CFrame.new(workspace.SpawnLocation.Position)
	ui.TextLabel.TextColor3 = Color3.fromRGB(255,0,0)
	ui.TextLabel:TweenPosition(UDim2.new(0.420, 0,0, 0),"Out","Linear",0.2)
	wait(0.1)
	ui.TextLabel:TweenPosition(UDim2.new(0.476, 0,0, 0),"In","Linear",0.2)
	wait(0.1)
	ui.TextLabel:TweenPosition(UDim2.new(0.445, 0,0, 0),"In","Linear",0.2)
	wait(2)
	ui:Destroy()
end

local function enableTimer(stage, playerName, gt)
	if player.Name == playerName then
	local timerClone = Timer:Clone()
	if not player.PlayerGui:FindFirstChild("Timer") then
		timerClone.Parent = player.PlayerGui
		timeLeft1 = stage1Configs.TimeLimit 
		if stage == 1 then
			inProgress1 = true
			for i=timeLeft1, 0, -1 do
				if inProgress1 == true then
					timerClone.TextLabel.Text = string.format("%02d:%02d", math.floor(timeLeft1/60), timeLeft1%60)
					timeLeft1 -= 1
					if timeLeft1 == -1 then
						invokeClientFail(timerClone)
						timeLeft1 = stage1Configs.TimeLimit
						inProgress1 = false
					end
					wait(1)
				end
			end
		elseif stage == 2 then
			inProgress2 = true
				timeLeft2 = stage2Configs.TimeLimit
				timeLeft2 = stage2Configs.TimeLimit 
			for i=timeLeft2, 0, -1 do
				if inProgress2 == true then
					timerClone.TextLabel.Text = string.format("%02d:%02d", math.floor(timeLeft2/60), timeLeft2%60)
					timeLeft2 -= 1
					if timeLeft2 == -1 then
						invokeClientFail(timerClone)
						stage2Configs = timeModule.StageTimes.Stage2
						inProgress2 = false
					end
					wait(1)
				end
			end
		elseif stage == 3 then
			inProgress3 = true
				timeLeft3 = stage3Configs.TimeLimit
			for i=timeLeft3, 0, -1 do
				if inProgress3 == true then
					timerClone.TextLabel.Text = string.format("%02d:%02d", math.floor(timeLeft3/60), timeLeft3%60)
					timeLeft3 -= 1
					if timeLeft3 == -1 then
						invokeClientFail(timerClone)
						timeLeft3 = stage3Configs.TimeLimit
						inProgress3 = false
					end
					wait(1)
				end
			end
		elseif stage == 4 then
			inProgress4 = true
				timeLeft4 = stage4Configs.TimeLimit
			for i=timeLeft4, 0, -1 do
				if inProgress4 == true then
					timerClone.TextLabel.Text = string.format("%02d:%02d", math.floor(timeLeft4/60), timeLeft4%60)
					timeLeft4 -= 1
					if timeLeft4 == -1 then
						invokeClientFail(timerClone)
						timeLeft4 = stage4Configs.TimeLimit
						inProgress4 = false
					end
					wait(1)
				end
				end
			elseif stage == 5 then
				inProgress5 = true
				timeLeft5 = stage5Configs.TimeLimit
				for i=timeLeft5, 0, -1 do
					if inProgress5 == true then
						timerClone.TextLabel.Text = string.format("%02d:%02d", math.floor(timeLeft5/60), timeLeft5%60)
						timeLeft5 -= 1
						if timeLeft5 == -1 then
							invokeClientFail(timerClone)
							timeLeft5 = stage5Configs.TimeLimit
							inProgress5 = false
						end
						wait(1)
					end
				end
			elseif stage == 6 then
				inProgress6 = true
				timeLeft6 = stage6Configs.TimeLimit
				for i=timeLeft6, 0, -1 do
					if inProgress6 == true then
						timerClone.TextLabel.Text = string.format("%02d:%02d", math.floor(timeLeft6/60), timeLeft6%60)
						timeLeft6 -= 1
						if timeLeft6 == -1 then
							invokeClientFail(timerClone)
							timeLeft6 = stage6Configs.TimeLimit
							inProgress6 = false
						end
						wait(1)
					end
				end
			elseif stage == 7 then
				inProgress7 = true
				timeLeft7 = stage7Configs.TimeLimit
				for i=timeLeft7, 0, -1 do
					if inProgress7 == true then
						timerClone.TextLabel.Text = string.format("%02d:%02d", math.floor(timeLeft7/60), timeLeft7%60)
						timeLeft7 -= 1
						if timeLeft7 == -1 then
							invokeClientFail(timerClone)
							timeLeft7 = stage7Configs.TimeLimit
							inProgress7 = false
						end
						wait(1)
					end
				end
			elseif stage == 8 then
				inProgressHardmode = true
				timeLeftHardmode = hardmodeConfigs.TimeLimit
				
				for i=timeLeftHardmode, 0, -1 do
					if inProgressHardmode == true then
						timerClone.TextLabel.Text = string.format("%02d:%02d", math.floor(timeLeftHardmode/60), timeLeftHardmode%60)
						timeLeftHardmode -= 1
						if timeLeftHardmode == -1 then
							invokeClientFail(timerClone)
							timeLeftHardmode = hardmodeConfigs.TimeLimit
							inProgressHardmode = false
						end
						wait(1)
					end
				end
		    end
		end
	end
end

local function stageCompleted(timeTaken, stage)
	player.PlayerGui.MainUI.StageCompleted.Visible = true
	player.PlayerGui.MainUI.StageCompleted.Text = "You completed "..stage.." with a time of "..timeTaken.." seconds!"
	player.PlayerGui:FindFirstChild("Timer"):Destroy()
	player.Character.HumanoidRootPart.CFrame = CFrame.new(workspace.SpawnLocation.Position)
	levelUpSound:Play()
	wait(2)
	player.PlayerGui.MainUI.StageCompleted.Visible = false
end


stageDoors[1].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName and db == false then
		if player.leaderstats.Level.Value >= 1 then
			db = true
			stageDoors[1].CanCollide = false
			enableTimer(1, playerName.Name)
			wait(0.5)
			db = false
		end
	end
end)

stageDoors[2].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName and db == false then
		if player.leaderstats.Level.Value >= 2 then
			db = true
			stageDoors[2].CanCollide = false
			enableTimer(2, playerName.Name)
			wait(0.5)
			db = false
		end
	end
end)

stageDoors[3].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName and db == false then
		if player.leaderstats.Level.Value >= 3 then
			db = true
			stageDoors[3].CanCollide = false
			enableTimer(3, playerName.Name)
			wait(0.5)
			db = false
		end
	end
end)

stageDoors[4].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName and db == false then
		if player.leaderstats.Level.Value >= 4 then
			db = true
			stageDoors[4].CanCollide = false
			enableTimer(4, playerName.Name)
			wait(0.5)
			db = false
		end
	end
end)

stageDoors[5].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName and db == false then
		if player.leaderstats.Level.Value >= 5 then
			db = true
			stageDoors[5].CanCollide = false
			enableTimer(5, playerName.Name)
			wait(0.5)
			db = false
		end
	end
end)

stageDoors[6].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName and db == false then
		if player.leaderstats.Level.Value >= 6 then
			db = true
			stageDoors[6].CanCollide = false
			enableTimer(6, playerName.Name)
			wait(0.5)
			db = false
		end
	end
end)

stageDoors[7].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName and db == false then
		db = true
		stageDoors[7].CanCollide = false
		enableTimer(7, playerName.Name)
		wait(0.5)
		db = false
	end
end)

stageDoors[8].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName and db == false then
		if player.leaderstats.Level.Value >= 8 then
			db = true
			stageDoors[8].CanCollide = false
			enableTimer(8, playerName.Name)
			wait(0.5)
			db = false
		end
	end
end)


stageEnds[1].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent).Name
	if player.Name == playerName and inProgress1 == true then
		inProgress1 = false
		local timeTaken = tonumber(stage1Configs.TimeLimit) - timeLeft1
		rewardPlayer:FireServer(timeTaken, "Stage1")
		timeLeft1 = stage1Configs.TimeLimit
		stageCompleted(timeTaken, "Stage 1")
	end
end)

stageEnds[2].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent).Name
	if player.Name == playerName and inProgress2 == true then
		inProgress2 = false
		local timeTaken = tonumber(stage2Configs.TimeLimit) - timeLeft2
		rewardPlayer:FireServer(timeTaken, "Stage2")
		timeLeft2 = stage2Configs.TimeLimit
		stageCompleted(timeTaken, "Stage 2")
	end
end)

stageEnds[3].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent).Name
	if player.Name == playerName and inProgress3 == true then
		inProgress3 = false
		local timeTaken = tonumber(stage3Configs.TimeLimit) - timeLeft3
		rewardPlayer:FireServer(timeTaken, "Stage3")
		timeLeft3 = stage3Configs.TimeLimit
		stageCompleted(timeTaken, "Stage 3")
	end
end)

stageEnds[4].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent).Name
	if player.Name == playerName and inProgress4 == true then
		inProgress4 = false
		local timeTaken = tonumber(stage4Configs.TimeLimit) - timeLeft4
		rewardPlayer:FireServer(timeTaken, "Stage4")
		timeLeft4 = stage4Configs.TimeLimit
		stageCompleted(timeTaken, "Stage 4")
	end
end)

stageEnds[5].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent).Name
	if player.Name == playerName and inProgress5 == true then
		inProgress5 = false
		local timeTaken = tonumber(stage5Configs.TimeLimit) - timeLeft5
		rewardPlayer:FireServer(timeTaken, "Stage5")
		timeLeft5 = stage5Configs.TimeLimit
		stageCompleted(timeTaken, "Stage 5")
	end
end)

stageEnds[6].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent).Name
	if player.Name == playerName and inProgress6 == true then
		inProgress6 = false
		local timeTaken = tonumber(stage6Configs.TimeLimit) - timeLeft6
		rewardPlayer:FireServer(timeTaken, "Stage6")
		timeLeft6 = stage6Configs.TimeLimit
		stageCompleted(timeTaken, "Stage 6")
	end
end)

stageEnds[7].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent).Name
	if player.Name == playerName and inProgress7 == true then
		inProgress7 = false
		local timeTaken = tonumber(stage7Configs.TimeLimit) - timeLeft7
		rewardPlayer:FireServer(timeTaken, "Stage7")
		timeLeft7 = stage7Configs.TimeLimit
		stageCompleted(timeTaken, "Christmas Stage")
	end
end)

stageEnds[8].Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent).Name
	if player.Name == playerName and inProgressHardmode == true then
		inProgressHardmode = false
		local timeTaken = tonumber(hardmodeConfigs.TimeLimit) - timeLeftHardmode
		rewardPlayer:FireServer(timeTaken, "StageHardmode")
		timeLeftHardmode = hardmodeConfigs.TimeLimit
		stageCompleted(timeTaken, "7")
	end
end)

antiDeath.Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
if playerName then
	if player.Name == playerName.Name then
		if inProgress1 == true then
			inProgress1 = false
			player.PlayerGui:FindFirstChild("Timer"):Destroy()
			local timerClone = Timer:Clone()
			timerClone.Parent = player.PlayerGui
			invokeClientFail(timerClone)
		end
		if inProgress2 == true then
			inProgress2 = false
			player.PlayerGui:FindFirstChild("Timer"):Destroy()
			local timerClone = Timer:Clone()
			timerClone.Parent = player.PlayerGui
			invokeClientFail(timerClone)
		end
		if inProgress3 == true then
			inProgress3 = false
			player.PlayerGui:FindFirstChild("Timer"):Destroy()
			local timerClone = Timer:Clone()
			timerClone.Parent = player.PlayerGui
			invokeClientFail(timerClone)
		end
		if inProgress4 == true then
			inProgress4 = false
			player.PlayerGui:FindFirstChild("Timer"):Destroy()
			local timerClone = Timer:Clone()
			timerClone.Parent = player.PlayerGui
			invokeClientFail(timerClone)
			end
			if inProgress5 == true then
				inProgress5 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress6 == true then
				inProgress6 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress7 == true then
				inProgress7 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgressHardmode == true then
				inProgressHardmode = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
		end
	end
end)

sendBackWall.Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName then
		if player.Name == playerName.Name then
			if inProgress1 == true then
				inProgress1 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress2 == true then
				inProgress2 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress3 == true then
				inProgress3 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress4 == true then
				inProgress4 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress5 == true then
				inProgress5 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress6 == true then
				inProgress6 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress7 == true then
				inProgress7 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgressHardmode == true then
				inProgressHardmode = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
		end
	end
end)

workspace.AntiDeat4.Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName then
		if player.Name == playerName.Name then
			if inProgress1 == true then
				inProgress1 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress2 == true then
				inProgress2 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress3 == true then
				inProgress3 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress4 == true then
				inProgress4 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress5 == true then
				inProgress5 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress6 == true then
				inProgress6 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress7 == true then
				inProgress7 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgressHardmode == true then
				inProgressHardmode = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
		end
	end
end)

workspace.AntiDeath3.Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName then
		if player.Name == playerName.Name then
			if inProgress1 == true then
				inProgress1 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress2 == true then
				inProgress2 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress3 == true then
				inProgress3 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress4 == true then
				inProgress4 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress5 == true then
				inProgress5 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress6 == true then
				inProgress6 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress7 == true then
				inProgress7 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgressHardmode == true then
				inProgressHardmode = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
		end
	end
end)

workspace.AntiDeath5.Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName then
		if player.Name == playerName.Name then
			if inProgress1 == true then
				inProgress1 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress2 == true then
				inProgress2 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress3 == true then
				inProgress3 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress4 == true then
				inProgress4 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress5 == true then
				inProgress5 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress6 == true then
				inProgress6 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress7 == true then
				inProgress7 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgressHardmode == true then
				inProgressHardmode = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
		end
	end
end)

workspace.AntiDeath2.Touched:Connect(function(hit)
	local playerName = game.Players:GetPlayerFromCharacter(hit.Parent)
	if playerName then
		if player.Name == playerName.Name then
			if inProgress1 == true then
				inProgress1 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress2 == true then
				inProgress2 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress3 == true then
				inProgress3 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress4 == true then
				inProgress4 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress5 == true then
				inProgress5 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress6 == true then
				inProgress6 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgress7 == true then
				inProgress7 = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
			if inProgressHardmode == true then
				inProgressHardmode = false
				player.PlayerGui:FindFirstChild("Timer"):Destroy()
				local timerClone = Timer:Clone()
				timerClone.Parent = player.PlayerGui
				invokeClientFail(timerClone)
			end
		end
	end
end)

	--enableTimer.OnServerEvent:Connect(function(player, stage)
	--	if player and stage == 1 then
	--		enableTimer:FireClient(player, 1)
	--	end

	--	if player and player.leaderstats.Level.Value >= 2 and stage == 2 then
			--enableTimer:FireClient(player, 2)
	--	end

	--	if player and player.leaderstats.Level.Value >= 3 and stage == 3 then
			--enableTimer:FireClient(player, 3)
	--	end

	--	if player and player.leaderstats.Level.Value >= 4 and stage == 4 then
		--	enableTimer:FireClient(player, 4)
		--end
	--end)