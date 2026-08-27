local players = game:GetService("Players")
local mps = game:GetService("MarketplaceService")

local firstDPID = 1222044075
local secondDPID = 1222044139
local thirdDPID = 1222044183
local fourthDPID = 1222044247
local fifthDPID = 1222044286
local sixthDPID = 1222044329

local function processReceipt(receiptInfo)
	local player = players:GetPlayerByUserId(receiptInfo.PlayerId)
	if not player then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	if receiptInfo.ProductId == firstDPID then
		if player then
			player.leaderstats.Coins.Value += 50
		end
	end
	if receiptInfo.ProductId == secondDPID then
		if player then
			player.leaderstats.Coins.Value += 150
		end
	end
	if receiptInfo.ProductId == thirdDPID then
		if player then
			player.leaderstats.Coins.Value += 500
		end
	end
	if receiptInfo.ProductId == fourthDPID then
		if player then
			player.leaderstats.Coins.Value += 1200
		end
	end
	if receiptInfo.ProductId == fifthDPID then
		if player then
			player.leaderstats.Coins.Value += 2500
		end
	end
	if receiptInfo.ProductId == sixthDPID then
		if player then
			player.leaderstats.Coins.Value += 5000
		end
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end


mps.ProcessReceipt = processReceipt