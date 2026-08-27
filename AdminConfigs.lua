local admins = {
	"Coder_Tom",
	"jord404",
	"mrflimflim",
	"OnlyOneSwervo"
}

local enableAdminUI = game.ReplicatedStorage:WaitForChild("AdminConfigs"):WaitForChild("EnableAdminUI")
local textService = game:GetService("TextService")

local JSP = game.ReplicatedStorage.AdminConfigs:WaitForChild("JSP")

local starterGui = game:GetService("StarterGui")
local sendMessageEvent = game.ReplicatedStorage:WaitForChild("GlobalAnnouncements"):WaitForChild("SendMessage")
local adminJoinEvent = game.ReplicatedStorage:WaitForChild("AdminConfigs"):WaitForChild("AdminJoin")

local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")

local enableKey = "L"

local cooldown = false

UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if player.Name == admins[1] or player.Name == admins[2] or player.Name == admins[3] or player.Name == admins[4] then
		if input.KeyCode == Enum.KeyCode[enableKey] and cooldown == false then
			cooldown = true
			if player.PlayerGui:FindFirstChild("CreateSystemMessage") then
				enableAdminUI:FireServer("Disable")
			elseif not player.PlayerGui:FindFirstChild("CreateSystemMessage") then
				enableAdminUI:FireServer("Enable")
			end
			wait(0.5)
			cooldown = false
		end
	end
end)

sendMessageEvent.OnClientEvent:Connect(function(message)
	starterGui:SetCore("ChatMakeSystemMessage", {
		Text = "System: "..message;
		Font = Enum.Font.Cartoon;
		Color = Color3.fromRGB(255, 204, 0);
		FontSize = Enum.FontSize.Size96;
	})
end)


adminJoinEvent.OnClientEvent:Connect(function(playerName)
	if playerName == "Coder_Tom" or player.Name == "jord404" or player.Name == "mrflimflim" or player.Name == "OnlyOneSwervo" then
		starterGui:SetCore("ChatMakeSystemMessage", {
			Text = "System: A moderator has joined the server.";
			Font = Enum.Font.Cartoon;
			Color = Color3.fromRGB(255, 0, 0);
			FontSize = Enum.FontSize.Size96;
		})
	end
end)

game.ReplicatedStorage.AdminConfigs.GiveChatTag.OnClientEvent:Connect(function(tagName, adminName, tagType)
	if tagType == "give" then
		starterGui:SetCore("ChatMakeSystemMessage", {
			Text = "System: "..adminName.." has given you the "..string.lower(tagName).." tag, you can equip it in the tags section!";
			Font = Enum.Font.Cartoon;
			Color = Color3.fromRGB(98, 255, 0);
			FontSize = Enum.FontSize.Size42;
		})
	elseif tagType == "remove" then
		starterGui:SetCore("ChatMakeSystemMessage", {
			Text = "System: "..adminName.." has removed your "..string.lower(tagName).." tag.";
			Font = Enum.Font.Cartoon;
			Color = Color3.fromRGB(255, 0, 4);
			FontSize = Enum.FontSize.Size42;
		})
	end
end)

game.ReplicatedStorage.AdminConfigs.ContentCreatorJoin.OnClientEvent:Connect(function()
	starterGui:SetCore("ChatMakeSystemMessage", {
		Text = "System: A content creator has joined the game.";
		Font = Enum.Font.Cartoon;
		Color = Color3.fromRGB(255, 0, 0);
		FontSize = Enum.FontSize.Size96;
	})
end)

JSP.OnClientEvent:Connect(function()
	script.Parent.EpicSound:Play()
	wait(0.1)
	player.PlayerGui.Blackout.Enabled = true
	wait(2)
	script.Parent.EpicSound:Stop()
	player.PlayerGui.Blackout.Enabled = false
end)

game.ReplicatedStorage.AdminConfigs.WarnPlayer.OnClientEvent:Connect(function(reason)
	starterGui:SetCore("ChatMakeSystemMessage", {
		Text = "System: You have been warned for: "..reason.." Warning "..player.Warnings.Value.."/5";
		Font = Enum.Font.Cartoon;
		Color = Color3.fromRGB(255, 0, 0);
		FontSize = Enum.FontSize.Size96;
	})
end)