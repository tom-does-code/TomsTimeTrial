local repStor = game:GetService("ReplicatedStorage")

local adminList = require(game.ServerStorage.AdminList)
local names = adminList.Names
local chatService = require(game.ServerScriptService:WaitForChild("ChatServiceRunner"):WaitForChild("ChatService"))


local function changeTag(player, text, color)
	local tags = {
		TagText = text
	}
	local speaker = chatService:GetSpeaker(player.Name)
	speaker:SetExtraData("Tags", {{TagText = text, TagColor = color}})

	speaker:SetExtraData("ChatColor", color)
end

game.Players.PlayerAdded:Connect(function(player)
	if player.Name == names.Name1 or player.Name == names.Name2 or player.Name == names.Name3 or player.Name == names.Name4 then
		repStor.AdminConfigs.AdminJoin:FireAllClients(player.Name)
	end
end)

game.ReplicatedStorage.AdminConfigs.GiveChatTag.OnServerEvent:Connect(function(player)
	if player.Name == names.Name1 or player.Name == names.Name2 or player.Name == names.Name3 or player.Name == names.Name4 then
		changeTag(player, "🛡️", Color3.fromRGB(255, 0, 0))
	else
		player:Kick("Exploiting")
		warn("Player exploiting: "..player.Name)
	end
end)