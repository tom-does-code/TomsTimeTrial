local PS = game:GetService("PhysicsService")
PS:CreateCollisionGroup("Player")
PS:CollisionGroupSetCollidable("Player","Player",false)

game.Players.PlayerAdded:Connect(function(Player)
	Player.CharacterAdded:Connect(function(char)
		char:WaitForChild("HumanoidRootPart")
		char:WaitForChild("Head")
		char:WaitForChild("Humanoid")
		for i, v in pairs(char:GetChildren()) do
			if v:IsA("BasePart") then
				PS:SetPartCollisionGroup(v,"Player")
			end
		end
	end)
end)















