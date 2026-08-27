local kickPlayer = game.ReplicatedStorage.AdminConfigs:WaitForChild("JSP")

local httpService = game:GetService("HttpService")


local adminModule = require(game.ServerStorage.AdminList)
local names = adminModule.Names

kickPlayer.OnServerEvent:Connect(function(player, kickedPlayer)
	if player.Name == names.Name1 or player.Name == names.Name2 or player.Name == names.Name3 or player.Name == names.Name4 then
		if game.Players:FindFirstChild(kickedPlayer) then
			kickPlayer:FireClient(game.Players:FindFirstChild(kickedPlayer))
		end
	else
		player:Kick("Exploiting")
		warn("Exploiter tried to jumpscare player.")
	end
end)

