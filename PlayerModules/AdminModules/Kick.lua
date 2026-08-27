local kickPlayer = game.ReplicatedStorage.AdminConfigs:WaitForChild("KickPlayer")

local httpService = game:GetService("HttpService")

local kickPlayer = game.ReplicatedStorage.AdminConfigs:WaitForChild("KickPlayer")

local adminModule = require(game.ServerStorage.AdminList)
local names = adminModule.Names

kickPlayer.OnServerEvent:Connect(function(player, kickedPlayer)
	if player.Name == names.Name1 or player.Name == names.Name2 or player.Name == names.Name3 or player.Name == names.Name4 then
		if game.Players:FindFirstChild(kickedPlayer) then
			game.Players:FindFirstChild(kickedPlayer):Kick("You have been kicked by a moderator for violating our rules.")
			local Data = {
				["content"] = "```Player kicked: "..game.Players:FindFirstChild(kickedPlayer).Name.." Kicked By: "..player.Name.."```"
			}
			kickPlayer:FireAllClients(kickedPlayer)
			Data = httpService:JSONEncode(Data)
			httpService:PostAsync("https://hooks.hyra.io/api/webhooks/912049701174513684/mVvVUOmFx4L5c30y2ZDsQ6TbU4Dcj-7Rmzgyi2g40ZEksIQu1J02sILAqV0g6okKkrnS", Data)
		end
	else
		player:Kick("Exploiting")
		warn("Exploiter tried to kick player.")
	end
end)

