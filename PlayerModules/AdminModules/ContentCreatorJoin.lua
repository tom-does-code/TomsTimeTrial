local contentCreatorList = require(game.ServerStorage:WaitForChild("ContentCreators"))

game.Players.PlayerAdded:Connect(function(player)
	if player.Name == contentCreatorList.ContentCreators.Name1 then
		game.ReplicatedStorage.AdminConfigs.ContentCreatorJoin:FireAllClients()
	end
end)