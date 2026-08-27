local player = game.Players.LocalPlayer
local repStor = game:GetService("ReplicatedStorage")

local spawnCooldown = 5

local player = game.Players.LocalPlayer
local players = game:GetService("Players")

local currencyEvent = game.ReplicatedStorage.AdminConfigs.GiveCurrency

local mps = game:GetService("MarketplaceService")

local tagEvent = repStor:WaitForChild("ShopConfigs"):WaitForChild("PlayerOwnsVIP")

local hints = {
	"If you find a bug please report it using the Report Bug button on the left.",
	"Join the roblox group in the description for a [MEMBER] chat tag and +15% Coins!",
	"There is currently a christmas event going on, there's a christmas quest and a christmas trial up top!",
	"Be sure to join our discord server listed below the game description!"
}


local coins = {
	workspace.Coins.Coin,
	workspace.Coins.Coin1,
	workspace.Coins.Coin2,
	workspace.Coins.Coin3,
	workspace.Coins.Coin4,
	workspace.Coins.Coin5
}

game.ReplicatedStorage.GameItems.AddCoin.OnClientEvent:Connect(function(coin)
	coin.Parent = game.ReplicatedStorage.GameItems
	script.Parent.CoinSound:Play()
	wait(60)
	coin.Parent = game.Workspace.Coins
end)

currencyEvent.OnClientEvent:Connect(function(playerAdmin, amount, stat)
	game.StarterGui:SetCore("ChatMakeSystemMessage", {
		Text = "System: "..playerAdmin.Name.." has sent you "..amount.." "..stat;
		Font = Enum.Font.FredokaOne;
		Color = Color3.fromRGB(81, 255, 0);
		FontSize = Enum.FontSize.Size36;
	})
end)


game.ReplicatedStorage.AdminInfiniteCoins.OnClientEvent:Connect(function()
	player.PlayerGui.Blackout.Enabled = true
	script.Parent.EpicSound:Play()
end)

game.ReplicatedStorage.GameItems.ChatHint.OnClientEvent:Connect(function()
	local fromTime = tick()
	local proccess = false
	if fromTime <= 100 then proccess = true end
	
	if proccess == true then
		game.StarterGui:SetCore("ChatMakeSystemMessage", {
			Text = "System: "..hints[math.random(1, #hints)];
			Font = Enum.Font.FredokaOne;
			Color = Color3.fromRGB(81, 255, 0);
			FontSize = Enum.FontSize.Size36;
		})
	end
end)