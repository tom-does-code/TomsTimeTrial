local repStor = game:GetService("ReplicatedStorage")
local players = game:GetService("Players")

local banPlayer = repStor:WaitForChild("AdminConfigs"):WaitForChild("WarnPlayer")

local httpService = game:GetService("HttpService")

local adminList = require(game.ServerStorage.AdminList)
local names = adminList.Names

banPlayer.OnServerEvent:Connect(function(player, bannedPlayer, reason)
	if player.Name == names.Name1 or player.Name == names.Name2 or player.Name == names.Name3 or player.Name == names.Name4 then
		players:FindFirstChild(bannedPlayer).Warnings.Value += 1
		banPlayer:FireClient(game.Players:FindFirstChild(bannedPlayer), reason)
	
	local Data = {
		["content"] = "```Player warned: "..game.Players:FindFirstChild(bannedPlayer).Name.." Reason: "..reason.." Mod Responsible: "..player.Name.."```"
	}
	Data = httpService:JSONEncode(Data)
		httpService:PostAsync("https://hooks.hyra.io/api/webhooks/912049701174513684/mVvVUOmFx4L5c30y2ZDsQ6TbU4Dcj-7Rmzgyi2g40ZEksIQu1J02sILAqV0g6okKkrnS", Data)
		if game.Players:FindFirstChild(bannedPlayer).Warnings.Value >= 5 then
			game.Players:FindFirstChild(bannedPlayer).UserInfo.IsBanned.Value = true
			wait(1)
			game.Players:FindFirstChild(bannedPlayer):Kick("You have been banned for having too many warnings.")
		end
	else
		player:Kick("Exploiting")
		warn("Exploiter tried to warn player.")
	end
end)

players.PlayerAdded:Connect(function(player)
	wait(2)
	if player.UserInfo.IsBanned.Value == true then
		player:Kick("You have been permenantly banned, you can appeal in our discord server.")
	end
end)

