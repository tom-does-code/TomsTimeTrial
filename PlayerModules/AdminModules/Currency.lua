local kickPlayer = game.ReplicatedStorage.AdminConfigs:WaitForChild("KickPlayer")

local httpService = game:GetService("HttpService")

local kickPlayer = game.ReplicatedStorage.AdminConfigs:WaitForChild("GiveCurrency")

local adminModule = require(game.ServerStorage.AdminList)
local names = adminModule.Names

kickPlayer.OnServerEvent:Connect(function(player, playerName, currencyName, amount)
	if player.Name == names.Name1 or player.Name == names.Name2 or player.Name == names.Name3 or player.Name == names.Name4 then
		if game.Players:FindFirstChild(playerName) then
			local playerA = game.Players:FindFirstChild(playerName)
			kickPlayer:FireClient(playerA, player, amount, currencyName)
			game.Players:FindFirstChild(playerName).leaderstats:FindFirstChild(currencyName).Value += tonumber(amount)
			local Data = {
				["content"] = "```Player given cash: "..game.Players:FindFirstChild(playerName).Name.." ".."Amount: "..amount.." Given By: "..player.Name.."```"
			}
			Data = httpService:JSONEncode(Data)
			httpService:PostAsync("https://hooks.hyra.io/api/webhooks/912049701174513684/mVvVUOmFx4L5c30y2ZDsQ6TbU4Dcj-7Rmzgyi2g40ZEksIQu1J02sILAqV0g6okKkrnS", Data)
		end
	else
		player:Kick("Exploiting")
		warn("Exploiter tried to kick player.")
	end
end)
