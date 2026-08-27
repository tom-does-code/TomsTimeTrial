local purchaseEvent = game.ReplicatedStorage.ShopConfigs:WaitForChild("PurchaseItem")
local players = game:GetService("Players")

local chatService = require(game.ServerScriptService:WaitForChild("ChatServiceRunner"):WaitForChild("ChatService"))

purchaseEvent.OnServerEvent:Connect(function(player, item)
	if item == "JumpHigher" and player.leaderstats.Coins.Value >= 50 then
		player.leaderstats.Coins.Value -= 50
		player.Character.Humanoid.JumpPower = 75
	elseif item == "SmallBody" and player.leaderstats.Coins.Value >= 100 then
		player.leaderstats.Coins.Value -= 100
		local HS =  player.Character.Humanoid.HeadScale
		local BDS = player.Character.Humanoid.BodyDepthScale
		local BWS = player.Character.Humanoid.BodyWidthScale
		local BHS = player.Character.Humanoid.BodyHeightScale

		HS.Value = HS.Value / 2
		BDS.Value = BDS.Value / 2
		BWS.Value = BWS.Value / 2
		BHS.Value = BHS.Value / 2
	elseif item == "SpeedCoil" then
		if player.leaderstats.Coins.Value >= 500 then
			player.leaderstats.Coins.Value -= 500
			local speedCoil = game.ReplicatedStorage.ShopConfigs["Speed Coil"]:Clone()
			speedCoil.Parent = player.Backpack
			player.BackpackItems.SpeedCoil.Value += 1
		end
	elseif item == "EpicChatTag" then
		if player.leaderstats.Coins.Value >= 1750 then
			player.leaderstats.Coins.Value -= 1750
			player.BackpackItems.EpicChatTag.Value = true
		end
	elseif item == "BronzeTimer" and player.leaderstats.Coins.Value >= 500 then
		player.leaderstats.Coins.Value -= 500
		player.Timers.BronzeTimer.Value = true
	elseif item == "SilverTimer" and player.leaderstats.Coins.Value >= 1250 then
		player.leaderstats.Coins.Value -= 1250
		player.Timers.SilverTimer.Value = true
	elseif item == "GoldTimer" and player.leaderstats.Coins.Value >= 3750 then
		player.leaderstats.Coins.Value -= 3750
		player.Timers.GoldTimer.Value = true
	elseif item == "Frontflip" and player.leaderstats.Coins.Value >= 750 then
		player.leaderstats.Coins.Value -= 750
		player.AnimationFolder.Frontflip.Value = true
	elseif item == "GreyTrail" then
		player.Trails.GreyTrail.Value += 1
		player.leaderstats.Coins.Value -= 150
	elseif item == "RedTrail" then
		player.Trails.RedTrail.Value += 1
		player.leaderstats.Coins.Value -= 500
	elseif item == "RainbowTrail" then
		player.Trails.RainbowTrail.Value += 1
		player.leaderstats.Coins.Value -= 1000
	end
end)

game.ReplicatedStorage.ShopConfigs.EquipTrail.OnServerEvent:Connect(function(player, trail)
		if trail == "GreyTrail" then
			local trails = game.ServerStorage.Trails
			local rainbowTrail = trails:WaitForChild("Grey"):Clone()
			rainbowTrail.Parent = player.Character.Head
			local attachment0 = Instance.new("Attachment", player.Character.Head)
			attachment0.Name = "TrailAttachment0"
			local attachment1 = Instance.new("Attachment", player.Character.HumanoidRootPart)
			attachment1.Name = "TrailAttachment1"
			rainbowTrail.Attachment0 = attachment0
			rainbowTrail.Attachment1 = attachment1
		elseif trail == "RainbowTrail" then
			local trails = game.ServerStorage.Trails
			local rainbowTrail = trails:WaitForChild("Rainbow"):Clone()
			rainbowTrail.Parent = player.Character.Head
			local attachment0 = Instance.new("Attachment", player.Character.Head)
			attachment0.Name = "TrailAttachment0"
			local attachment1 = Instance.new("Attachment", player.Character.HumanoidRootPart)
			attachment1.Name = "TrailAttachment1"
			rainbowTrail.Attachment0 = attachment0
			rainbowTrail.Attachment1 = attachment1
		elseif trail == "RedTrail" then
			local trails = game.ServerStorage.Trails
			local rainbowTrail = trails:WaitForChild("Red"):Clone()
			rainbowTrail.Parent = player.Character.Head
			local attachment0 = Instance.new("Attachment", player.Character.Head)
			attachment0.Name = "TrailAttachment0"
			local attachment1 = Instance.new("Attachment", player.Character.HumanoidRootPart)
			attachment1.Name = "TrailAttachment1"
			rainbowTrail.Attachment0 = attachment0
			rainbowTrail.Attachment1 = attachment1
	end
end)

game.Players.PlayerAdded:Connect(function(player)
	wait(2)
	if player.BackpackItems.SpeedCoil.Value == true then
		local newCoil = game.ReplicatedStorage.ShopConfigs:WaitForChild("Speed Coil"):Clone()
		newCoil.Parent = player.Backpack
	end
end)