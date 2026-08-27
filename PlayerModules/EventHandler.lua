local repStor = game:GetService("ReplicatedStorage")

local christmasFolder = workspace:WaitForChild("ChristmasEvent")

local claimSantaHat = repStor:WaitForChild("EventItems"):WaitForChild("Christmas"):WaitForChild("ClaimSantaHat")

christmasFolder.SantaHatFirst.ClickDetector.MouseClick:Connect(function(player)
	player.ChristmasFolder.AmountOfHats.Value += 1
	player.ChristmasFolder.ClaimedFirst.Value = true
	claimSantaHat:FireClient(player, "SantaHatFirst")
end)

christmasFolder.SantaHatSecond.ClickDetector.MouseClick:Connect(function(player)
	player.ChristmasFolder.AmountOfHats.Value += 1
	player.ChristmasFolder.ClaimedSecond.Value = true
	claimSantaHat:FireClient(player, "SantaHatSecond")
end)

christmasFolder.SantaHatThird.ClickDetector.MouseClick:Connect(function(player)
	player.ChristmasFolder.AmountOfHats.Value += 1
	player.ChristmasFolder.ClaimedThird.Value = true
	claimSantaHat:FireClient(player, "SantaHatThird")
end)

christmasFolder.SantaHatFourth.ClickDetector.MouseClick:Connect(function(player)
	player.ChristmasFolder.AmountOfHats.Value += 1
	player.ChristmasFolder.ClaimedFourth.Value = true
	claimSantaHat:FireClient(player, "SantaHatFourth")
end)

christmasFolder.SantaHatFifth.ClickDetector.MouseClick:Connect(function(player)
	player.ChristmasFolder.AmountOfHats.Value += 1
	player.ChristmasFolder.ClaimedFifth.Value = true
	claimSantaHat:FireClient(player, "SantaHatFifth")
end)

repStor.EventItems.Christmas.CompletedEvent.OnServerEvent:Connect(function(player)
	player.BackpackItems.SantaChatTag.Value = true
	player.leaderstats.Coins.Value += 500
end)