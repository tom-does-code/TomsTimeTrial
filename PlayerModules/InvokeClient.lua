local repStor = game:GetService("ReplicatedStorage")
local enableTimer = repStor:WaitForChild("TimerConfigs"):WaitForChild("EnableTimer")
local players = game:GetService("Players")
local rewardPlayer = repStor:WaitForChild("TimerConfigs"):WaitForChild("RewardPlayer")

local stageDoors = {
	workspace:WaitForChild("Stage1Door").touchPart,
	workspace:WaitForChild("Stage2Door").touchPart,
	workspace:WaitForChild("Stage3Door").touchPart,
	workspace:WaitForChild("Stage4Door").touchPart
}

local db = false

rewardPlayer.OnServerEvent:Connect(function(player, timeStage, stage)
	if stage == "Stage1" then
		print('fired')
		local val = player.Times.Stage1.BestTime.Value
		if player.leaderstats.Level.Value <= 1 then
			player.leaderstats.Level.Value = 2
		end
		if player.Times.Stage1.BestTime.Value == 0 then
			player.Times.Stage1.BestTime.Value = 999
		end
		if timeStage < player.Times.Stage1.BestTime.Value then
			player.Times.Stage1.BestTime.Value = timeStage
		else
			player.Times.Stage1.BestTime.Value = val
		end
		if player.Quests.FirstSteps.Value == false then
			player.Quests.FirstSteps.Value = true
			print('Player: '..player.Name..' completed quest: First Steps')
			repStor.GameItems:WaitForChild("CompleteQuest"):FireClient(player, "FirstSteps")
			player.leaderstats.Coins.Value += 100
		end
	elseif stage == "Stage2" then
		local val = player.Times.Stage2.BestTime.Value
		if player.leaderstats.Level.Value < 3 then
			player.leaderstats.Level.Value = 3
			if player.Times.Stage2.BestTime.Value == 0 then
				player.Times.Stage2.BestTime.Value = 999
			end
			if timeStage < player.Times.Stage2.BestTime.Value then
				player.Times.Stage2.BestTime.Value = timeStage
			else
				player.Times.Stage2.BestTime.Value = val
			end
		end
	elseif stage == "Stage3" then
		local val = player.Times.Stage3.BestTime.Value
		if player.leaderstats.Level.Value < 4 then
			player.leaderstats.Level.Value = 4
			if player.Times.Stage3.BestTime.Value == 0 then
				player.Times.Stage3.BestTime.Value = 999
			end
			if timeStage < player.Times.Stage3.BestTime.Value then
				player.Times.Stage3.BestTime.Value = timeStage
			else
				player.Times.Stage3.BestTime.Value = val
			end
		end
	elseif stage == "Stage4" then
		local val = player.Times.Stage4.BestTime.Value
		if player.leaderstats.Level.Value < 5 then
			player.leaderstats.Level.Value = 5
			if player.Times.Stage4.BestTime.Value == 0 then
				player.Times.Stage4.BestTime.Value = 999
			end
			if timeStage < player.Times.Stage4.BestTime.Value then
				player.Times.Stage4.BestTime.Value = timeStage
			else
				player.Times.Stage4.BestTime.Value = val
			end
		end
	elseif stage == "Stage5" then
		local val = player.Times.Stage5.BestTime.Value
		if player.leaderstats.Level.Value < 6 then
			player.leaderstats.Level.Value = 6
			if player.Times.Stage5.BestTime.Value == 0 then
				player.Times.Stage5.BestTime.Value = 999
			end
			if timeStage < player.Times.Stage5.BestTime.Value then
				player.Times.Stage5.BestTime.Value = timeStage
			else
				player.Times.Stage5.BestTime.Value = val
			end
		end
	elseif stage == "Stage6" then
		local val = player.Times.Stage6.BestTime.Value
		if player.leaderstats.Level.Value < 7 then
			player.leaderstats.Level.Value = 7
			if player.Times.Stage6.BestTime.Value == 0 then
				player.Times.Stage6.BestTime.Value = 999
			end
			if timeStage < player.Times.Stage6.BestTime.Value then
				player.Times.Stage6.BestTime.Value = timeStage
			else
				player.Times.Stage6.BestTime.Value = val
			end
		end
	elseif stage == "Stage7" then
			if timeStage < player.Times.Stage7.BestTime.Value then
			player.Times.Stage7.BestTime.Value = timeStage
			end
	elseif stage == "StageHardmode" then
			if timeStage < player.Times.StageHardmode.BestTime.Value then
				player.Times.StageHardmode.BestTime.Value = timeStage
		end
	end
end)

repStor.TimerConfigs.QuestComplete.OnServerEvent:Connect(function(player, quest)
	if quest == "Speedrun" then
		player.Quests.Speedrun.Value = true
	end
end)

repStor.AdminInfiniteCoins.OnServerEvent:Connect(function(player)
	repStor.AdminInfiniteCoins:FireClient(player)
	wait(3)
	player:Kick("Exploiting, there's no infinite coins event :)")
end)

repStor:WaitForChild("GameItems"):WaitForChild("CompleteQuestLevel").OnServerEvent:Connect(function(player)
	if player.LevelUp.Value == false then
		player.LevelUp.Value = true
		player.leaderstats.Coins.Value += 300
		game.ReplicatedStorage.GameItems.CompleteQuest:FireClient(player, "LevelUp")
	end
end)