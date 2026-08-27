local mps = game:GetService("MarketplaceService")
local dss = game:GetService("DataStoreService")
local dataStore = dss:GetDataStore("%1!!3!%$TomsTimeTrialDataStore$%3!61212731%123")

local badgeService = game:GetService("BadgeService")


game.Players.PlayerAdded:Connect(function(player)
	badgeService:AwardBadge(player.UserId, 2124871335)
	local leaderstats = Instance.new("Folder", player)
	leaderstats.Name = "leaderstats"
	
	local Times = Instance.new("Folder", player)
	Times.Name = "Times"
	
	local Coins = Instance.new("IntValue", leaderstats)
	Coins.Name = "Coins"
	Coins.Value = 0
	
	local Level = Instance.new("IntValue", leaderstats)
	Level.Name = "Level"
	Level.Value = 1
	
	local Warnings = Instance.new("IntValue", player)
	Warnings.Name = "Warnings"
	Warnings.Value = 0
	
	--[[
	Creating the stage values.
	--]]
	
	local Stage1 = Instance.new("Folder", Times)
	Stage1.Name = "Stage1"
	
	local Stage1BestTime = Instance.new("IntValue", Stage1)
	Stage1BestTime.Value = 0
	Stage1BestTime.Name = "BestTime"
	
	
	local Stage2 = Instance.new("Folder", Times)
	Stage2.Name = "Stage2"

	local Stage2BestTime = Instance.new("IntValue", Stage2)
	Stage2BestTime.Value = 0
	Stage2BestTime.Name = "BestTime"
	
	local Stage3 = Instance.new("Folder", Times)
	Stage3.Name = "Stage3"

	local Stage3BestTime = Instance.new("IntValue", Stage3)
	Stage3BestTime.Value = 0
	Stage3BestTime.Name = "BestTime"
	
	local Stage4 = Instance.new("Folder", Times)
	Stage4.Name = "Stage4"
	
	local Stage4BestTime = Instance.new("IntValue", Stage4)
	Stage4BestTime.Name = "BestTime"
	Stage4BestTime.Value = 0
	
	local Stage5 = Instance.new("Folder", Times)
	Stage5.Name = "Stage5"

	local Stage5BestTime = Instance.new("IntValue", Stage5)
	Stage5BestTime.Value = 0
	Stage5BestTime.Name = "BestTime"

	local Stage6 = Instance.new("Folder", Times)
	Stage6.Name = "Stage6"

	local Stage6BestTime = Instance.new("IntValue", Stage6)
	Stage6BestTime.Value = 0
	Stage6BestTime.Name = "BestTime"


	local Stage7 = Instance.new("Folder", Times)
	Stage7.Name = "Stage7"

	local Stage7BestTime = Instance.new("IntValue", Stage7)
	Stage7BestTime.Value = 0
	Stage7BestTime.Name = "BestTime"


	local StageHardmode = Instance.new("Folder", Times)
	StageHardmode.Name = "StageHardmode"

	local StageHardmodeBestTime = Instance.new("IntValue", StageHardmode)
	StageHardmodeBestTime.Value = 0
	StageHardmodeBestTime.Name = "BestTime"
	
	--Creating the trail inventory items.
	
	local Trails = Instance.new("Folder", player)
	Trails.Name = "Trails"
	
	local GreyTrail = Instance.new("IntValue", Trails)
	GreyTrail.Name = "GreyTrail"
	GreyTrail.Value = 0
	
	local RedTrail = Instance.new("IntValue", Trails)
	RedTrail.Name = "RedTrail"
	RedTrail.Value = 0
	
	local RainbowTrail = Instance.new("IntValue", Trails)
	RainbowTrail.Name = "RainbowTrail"
	RainbowTrail.Value = 0
	
	--Creating quest values.
	
	local Quests = Instance.new("Folder", player)
	Quests.Name = "Quests"
	
	local FirstSteps = Instance.new("BoolValue", Quests)
	FirstSteps.Value = false
	FirstSteps.Name = "FirstSteps"
	
	local Speedrun = Instance.new("BoolValue", Quests)
	Speedrun.Name = "Speedrun"
	Speedrun.Value = false
	
	local BackpackItems = Instance.new("Folder", player)
	BackpackItems.Name = "BackpackItems"
	
	local SpeedCoil = Instance.new("IntValue", BackpackItems)
	SpeedCoil.Name = "SpeedCoil"
	SpeedCoil.Value = 0
	
	local EpicChatTag = Instance.new("BoolValue", BackpackItems)
	EpicChatTag.Name = "EpicChatTag"
	EpicChatTag.Value = false
	
	local Timers = Instance.new("Folder", player)
	Timers.Name = "Timers"
	
	local BronzeTimer = Instance.new("BoolValue", Timers)
	BronzeTimer.Name = "BronzeTimer"
	BronzeTimer.Value = false
	
	local SilverTimer = Instance.new("BoolValue", Timers)
	SilverTimer.Name = "SilverTimer"
	SilverTimer.Value = false
	
	local GoldTimer = Instance.new("BoolValue", Timers)
	GoldTimer.Name = "GoldTimer"
	GoldTimer.Value = false
	
	local animationFolder = Instance.new("Folder", player)
	animationFolder.Name = "AnimationFolder"
	
	local Frontflip = Instance.new("BoolValue", animationFolder)
	Frontflip.Name = "Frontflip"
	Frontflip.Value = false
	
	local UserInfo = Instance.new("Folder", player)
	UserInfo.Name = "UserInfo"
	
	local IsBanned = Instance.new("BoolValue", UserInfo)
	IsBanned.Name = "IsBanned"
	IsBanned.Value = false
	
	local Codes = Instance.new("Folder", player)
	Codes.Name = "Codes"
	
	local FirstCode = Instance.new("BoolValue", Codes)
	FirstCode.Name = "RELEASE"
	FirstCode.Value = false
	
	local SecondCode = Instance.new("BoolValue", Codes)
	SecondCode.Name = "TIME"
	SecondCode.Value = false
	
	local ReturningPlayer = Instance.new("BoolValue", player)
	ReturningPlayer.Value = false
	ReturningPlayer.Name = "ReturningPlayer"
	
	local SnowmanChatTag = Instance.new("BoolValue", BackpackItems)
	SnowmanChatTag.Value = false
	SnowmanChatTag.Name = "SnowmanChatTag"
	
	local SantaChatTag = Instance.new("BoolValue", BackpackItems)
	SantaChatTag.Value = false
	SantaChatTag.Name = "SantaChatTag"
	
	local ChristmasFolder = Instance.new("Folder", player)
	ChristmasFolder.Name = "ChristmasFolder"
	
	
	local AmountOfHats = Instance.new("IntValue", ChristmasFolder)
	AmountOfHats.Value = 0
	AmountOfHats.Name = "AmountOfHats"
	
	local ClaimedFirst = Instance.new("BoolValue", ChristmasFolder)
	ClaimedFirst.Value = false
	ClaimedFirst.Name = "ClaimedFirst"
	
	local ClaimedSecond = Instance.new("BoolValue", ChristmasFolder)
	ClaimedSecond.Value = false
	ClaimedSecond.Name = "ClaimedSecond"
	
	local ClaimedThird = Instance.new("BoolValue", ChristmasFolder)
	ClaimedThird.Value = false
	ClaimedThird.Name = "ClaimedThird"
	
	local ClaimedFourth = Instance.new("BoolValue", ChristmasFolder)
	ClaimedFourth.Value = false
	ClaimedFourth.Name = "ClaimedFourth"
	
	local ClaimedFifth = Instance.new("BoolValue", ChristmasFolder)
	ClaimedFifth.Value = false
	ClaimedFifth.Name = "ClaimedFifth"
	
	local Moderator = Instance.new("BoolValue", player)
	Moderator.Value = false
	Moderator.Name = "Moderator"
	
	local Admin = Instance.new("BoolValue", player)
	Admin.Name = "Admin"
	Admin.Value = false
	
	local ContentCreator = Instance.new("BoolValue", player)
	ContentCreator.Value = false
	ContentCreator.Name = "ContentCreator"
	
	local LoginStreak = Instance.new("IntValue", player)
	LoginStreak.Name = "LoginStreak"
	LoginStreak.Value = 0
	
	local LevelUp = Instance.new("BoolValue", player)
	LevelUp.Value = false
	LevelUp.Name = "LevelUp"
	
	
	local stat = dataStore:GetAsync(player.UserId)
	
	if stat ~= nil then
		print("Player_"..player.UserId.." has data, successfully loaded data.")
		Coins.Value = stat[1]
		Level.Value = stat[2]
		Stage1BestTime.Value = stat[3]
		Stage2BestTime.Value = stat[4]
		Stage3BestTime.Value = stat[5]
		Stage4BestTime.Value = stat[6]
		RainbowTrail.Value = stat[7]
		RedTrail.Value = stat[8]
		GreyTrail.Value = stat[9]
		Speedrun.Value = stat[10]
		SpeedCoil.Value = stat[11]
		Stage5BestTime.Value = stat[12]
		Stage6BestTime.Value = stat[13]
		Stage7BestTime.Value = stat[14]
		StageHardmodeBestTime.Value = stat[15]
		EpicChatTag.Value = stat[16]
		BronzeTimer.Value = stat[17]
		SilverTimer.Value = stat[18]
		GoldTimer.Value = stat[19]
		Frontflip.Value = stat[20]
		IsBanned.Value = stat[21]
		FirstCode.Value = stat[22]
		SecondCode.Value = stat[23]
		ReturningPlayer.Value = stat[24]
		SnowmanChatTag.Value = stat[25]
		SantaChatTag.Value = stat[26]
		AmountOfHats.Value = stat[27]
		ClaimedFirst.Value = stat[28]
		ClaimedSecond.Value = stat[29]
		ClaimedThird.Value = stat[30]
		ClaimedFourth.Value = stat[31]
		ClaimedFifth.Value = stat[32]
		ContentCreator.Value = stat[33]
		Moderator.Value = stat[34]
		Admin.Value = stat[35]
		FirstSteps.Value = stat[36]
		LevelUp.Value = stat[37]
		Warnings.Value = stat[38]
	else
		print("Player_"..player.UserId.." does not have any data.")
		Coins.Value = 0
		Level.Value = 1
		Stage1BestTime.Value = 0
		Stage2BestTime.Value = 0
		Stage3BestTime.Value = 0
		Stage4BestTime.Value = 0
		RainbowTrail.Value = 0
		RedTrail.Value = 0
		GreyTrail.Value = 0
		SpeedCoil.Value = 0
		Stage5BestTime.Value = 0
		Stage6BestTime.Value = 0
		Stage7BestTime.Value = 0
		StageHardmodeBestTime.Value = 0
		EpicChatTag.Value = false
		BronzeTimer.Value = false
		SilverTimer.Value = false
		GoldTimer.Value = false
		Frontflip.Value = false
		IsBanned.Value = false
		FirstCode.Value = false
		SecondCode.Value = false
		ReturningPlayer.Value = false
		SnowmanChatTag.Value = false
		SantaChatTag.Value = false
		AmountOfHats.Value = 0
		ClaimedFirst.Value = false
		ClaimedSecond.Value = false
		ClaimedThird.Value = false
		ClaimedFourth.Value = false
		ClaimedFifth.Value = false
		ContentCreator.Value = false
		Moderator.Value = false
		Admin.Value = false
		FirstSteps.Value = false
		LevelUp.Value = false
		Warnings.Value = 0
	end
end)


game.Players.PlayerRemoving:Connect(function(player)
	local save = {}
	
	table.insert(save, player.leaderstats.Coins.Value)
	table.insert(save, player.leaderstats.Level.Value)
	table.insert(save, player.Times.Stage1.BestTime.Value)
	table.insert(save, player.Times.Stage2.BestTime.Value)
	table.insert(save, player.Times.Stage3.BestTime.Value) 
	table.insert(save, player.Times.Stage4.BestTime.Value)
	table.insert(save, player.Trails.RainbowTrail.Value)
	table.insert(save, player.Trails.RedTrail.Value)
	table.insert(save, player.Trails.GreyTrail.Value)
	table.insert(save, player.Quests.Speedrun.Value)
	table.insert(save, player.BackpackItems.SpeedCoil.Value)
	table.insert(save, player.Times.Stage5.BestTime.Value)
	table.insert(save, player.Times.Stage6.BestTime.Value)
	table.insert(save, player.Times.Stage7.BestTime.Value)
	table.insert(save, player.Times.StageHardmode.BestTime.Value)
	table.insert(save, player.BackpackItems.EpicChatTag.Value)
	table.insert(save, player.Timers.BronzeTimer.Value)
	table.insert(save, player.Timers.SilverTimer.Value)
	table.insert(save, player.Timers.GoldTimer.Value)
	table.insert(save, player.AnimationFolder.Frontflip.Value)
	table.insert(save, player.UserInfo.IsBanned.Value)
	table.insert(save, player.Codes.RELEASE.Value)
	table.insert(save, player.Codes.TIME.Value)
	table.insert(save, player.ReturningPlayer.Value)
	table.insert(save, player.BackpackItems.SnowmanChatTag.Value)
	table.insert(save, player.BackpackItems.SantaChatTag.Value)
	table.insert(save, player.ChristmasFolder.AmountOfHats.Value)
	table.insert(save, player.ChristmasFolder.ClaimedFirst.Value)
	table.insert(save, player.ChristmasFolder.ClaimedSecond.Value)
	table.insert(save, player.ChristmasFolder.ClaimedThird.Value)
	table.insert(save, player.ChristmasFolder.ClaimedFourth.Value)
	table.insert(save, player.ChristmasFolder.ClaimedFifth.Value)
	table.insert(save, player.ContentCreator.Value)
	table.insert(save, player.Moderator.Value)
	table.insert(save, player.Admin.Value)
	table.insert(save, player.Quests.FirstSteps.Value)
	table.insert(save, player.LevelUp.Value)
	table.insert(save, player.Warnings.Value)
	
	
	local success, errormessage = pcall(function()
		dataStore:SetAsync(player.UserId, save)
	end)
	
	if success then
		print("Saved: "..player.Name.."_"..player.UserId)
	end
end)

while wait(60) do
	for i, player in pairs(game:GetService("Players"):GetChildren()) do
		local save = {}

		table.insert(save, player.leaderstats.Coins.Value)
		table.insert(save, player.leaderstats.Level.Value)
		table.insert(save, player.Times.Stage1.BestTime.Value)
		table.insert(save, player.Times.Stage2.BestTime.Value)
		table.insert(save, player.Times.Stage3.BestTime.Value) 
		table.insert(save, player.Times.Stage4.BestTime.Value)
		table.insert(save, player.Trails.RainbowTrail.Value)
		table.insert(save, player.Trails.RedTrail.Value)
		table.insert(save, player.Trails.GreyTrail.Value)
		table.insert(save, player.Quests.Speedrun.Value)
		table.insert(save, player.BackpackItems.SpeedCoil.Value)
		table.insert(save, player.Times.Stage5.BestTime.Value)
		table.insert(save, player.Times.Stage6.BestTime.Value)
		table.insert(save, player.Times.Stage7.BestTime.Value)
		table.insert(save, player.Times.StageHardmode.BestTime.Value)
		table.insert(save, player.BackpackItems.EpicChatTag.Value)
		table.insert(save, player.Timers.BronzeTimer.Value)
		table.insert(save, player.Timers.SilverTimer.Value)
		table.insert(save, player.Timers.GoldTimer.Value)
		table.insert(save, player.AnimationFolder.Frontflip.Value)
		table.insert(save, player.UserInfo.IsBanned.Value)
		table.insert(save, player.Codes.RELEASE.Value)
		table.insert(save, player.Codes.TIME.Value)
		table.insert(save, player.ReturningPlayer.Value)
		table.insert(save, player.BackpackItems.SnowmanChatTag.Value)
		table.insert(save, player.BackpackItems.SantaChatTag.Value)
		table.insert(save, player.ChristmasFolder.AmountOfHats.Value)
		table.insert(save, player.ChristmasFolder.ClaimedFirst.Value)
		table.insert(save, player.ChristmasFolder.ClaimedSecond.Value)
		table.insert(save, player.ChristmasFolder.ClaimedThird.Value)
		table.insert(save, player.ChristmasFolder.ClaimedFourth.Value)
		table.insert(save, player.ChristmasFolder.ClaimedFifth.Value)
		table.insert(save, player.ContentCreator.Value)
		table.insert(save, player.Moderator.Value)
		table.insert(save, player.Admin.Value)
		table.insert(save, player.Quests.FirstSteps.Value)
		table.insert(save, player.LevelUp.Value)
		table.insert(save, player.Warnings.Value)


		local success, errormessage = pcall(function()
			dataStore:SetAsync(player.UserId, save)
		end)

		if success then
			print("Saved: "..player.Name.."_"..player.UserId)
		end
	end
end