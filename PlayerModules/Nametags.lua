local repStor = game:GetService("ReplicatedStorage")
local mps = game:GetService("MarketplaceService")

local chatService = require(game.ServerScriptService:WaitForChild("ChatServiceRunner"):WaitForChild("ChatService"))

game.Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(char)
		local nametag = game.ReplicatedStorage:WaitForChild("Nametag"):Clone()

		nametag.Parent = char.HumanoidRootPart
		nametag.Text.Text = player.Name
	end)
end)

repStor.Nametags:WaitForChild("ChangeText").OnServerEvent:Connect(function(player, text)
	if mps:UserOwnsGamePassAsync(player.UserId, 24907663) then
		player.Character.HumanoidRootPart.Nametag.Text.Text = text
	else
		mps:PromptGamePassPurchase(player, 24907663)
	end
end)

repStor.Nametags:WaitForChild("ChangeColor").OnServerEvent:Connect(function(player, color)
	if mps:UserOwnsGamePassAsync(player.UserId, 24907663) then
		player.Character.HumanoidRootPart.Nametag.Text.TextColor3 = color
	else
		mps:PromptGamePassPurchase(player, 24907663)
	end
end)

game.Players.PlayerAdded:Connect(function(player)
	if player:WaitForChild("BackpackItems"):WaitForChild("EpicChatTag").Value == true then
		local speaker = chatService:GetSpeaker(player.Name)
		speaker:SetExtraData("Tags", {{TagText = "EPIC"}})

		speaker:SetExtraData("ChatColor", Color3.fromRGB(0,255,255))
	end
end)