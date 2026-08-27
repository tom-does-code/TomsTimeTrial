local repStor = game:GetService("ReplicatedStorage")

local completedEvent = repStor:WaitForChild("EventItems"):WaitForChild("Christmas"):WaitForChild("CompletedEvent")
local claimHatEvent = repStor:WaitForChild("EventItems"):WaitForChild("Christmas"):WaitForChild("ClaimSantaHat")

local player = game.Players.LocalPlayer
local seconds = tick()

claimHatEvent.OnClientEvent:Connect(function(modelName)
	workspace:WaitForChild("ChristmasEvent"):FindFirstChild(modelName):Destroy()
	player.PlayerGui.MainUI.QuestProgression.Text = "Quest Progression: Hat Hunt "..player.ChristmasFolder.AmountOfHats.Value.."/5"
	player.PlayerGui.MainUI.QuestProgression:TweenPosition(UDim2.new(0.441, 0,0.018, 100),"In","Bounce",0.5)
	wait(2)
	player.PlayerGui.MainUI.QuestProgression:TweenPosition(UDim2.new(0.441, 0,-1.018, 100),"Out","Sine",0.5)
end)

player:WaitForChild("ChristmasFolder").AmountOfHats:GetPropertyChangedSignal("Value"):Connect(function()
	local timePassed = tick() - seconds
	if player.ChristmasFolder.AmountOfHats.Value == 5 and timePassed > 2 then
		completedEvent:FireServer()
		player.PlayerGui.MainUI.HatHuntCompleted.Visible = true
		wait(2)
		player.PlayerGui.MainUI.HatHuntCompleted.Visible = false
	end
end)

wait(1)

if player.ChristmasFolder.ClaimedFirst.Value == true then
	workspace.ChristmasEvent.SantaHatFirst:Destroy()
end

if player.ChristmasFolder.ClaimedSecond.Value == true then
	workspace.ChristmasEvent.SantaHatSecond:Destroy()
end

if player.ChristmasFolder.ClaimedThird.Value == true then
	workspace.ChristmasEvent.SantaHatThird:Destroy()
end

if player.ChristmasFolder.ClaimedFourth.Value == true then
	workspace.ChristmasEvent.SantaHatFourth:Destroy()
end

if player.ChristmasFolder.ClaimedFifth.Value == true then
	workspace.ChristmasEvent.SantaHatFifth:Destroy()
end