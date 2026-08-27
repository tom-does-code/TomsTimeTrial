local repStor = game:GetService("ReplicatedStorage")
local promptTutorial = repStor:WaitForChild("TutorialItems"):WaitForChild("PromptTutorial")

local players = game:GetService("Players")

promptTutorial.OnServerEvent:Connect(function(player)
	if player.ReturningPlayer.Value == false then
		promptTutorial:FireClient(player)
		player.ReturningPlayer.Value = true
	end
end)