local repStor = game:GetService("ReplicatedStorage")
local redeemCode = repStor:WaitForChild("GameItems"):WaitForChild("RedeemCode")

local players = game:GetService("Players")

redeemCode.OnServerEvent:Connect(function(player, codeInput)
	if codeInput == "RELEASE" and player.Codes.RELEASE.Value == false then
		player.Codes.RELEASE.Value = true
		player.leaderstats.Coins.Value += 100
	elseif codeInput == "TIME" and player.Codes.TIME.Value == false then
		player.Codes.TIME.Value = true
		player.leaderstats.Coins.Value += 150
	end
end)