local repStor = game:GetService("ReplicatedStorage")
local chatEvent = repStor:WaitForChild("GameItems"):WaitForChild("ChatHint")

while wait(100) do
	chatEvent:FireAllClients()
end