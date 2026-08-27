local kickPlayer = game.ReplicatedStorage.AdminConfigs:WaitForChild("KickPlayer")
local banPlayer = game.ReplicatedStorage.AdminConfigs:WaitForChild("BanPlayer")
local starterGui = game:GetService("StarterGui")

kickPlayer.OnClientEvent:Connect(function(playerName)
	starterGui:SetCore("ChatMakeSystemMessage", {
		Text = "System: "..playerName.." has been kicked from the server.";
		Font = Enum.Font.FredokaOne;
		Color = Color3.fromRGB(255, 226, 0);
		FontSize = Enum.FontSize.Size96;
	})
end)

banPlayer.OnClientEvent:Connect(function(playerName)
	starterGui:SetCore("ChatMakeSystemMessage", {
		Text = "System: "..playerName.." has been banned.";
		Font = Enum.Font.FredokaOne;
		Color = Color3.fromRGB(255, 226, 0);
		FontSize = Enum.FontSize.Size96;
	})
end)