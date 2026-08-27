local players = game:GetService("Players")

local repStor = game:GetService("ReplicatedStorage")
local recordsFolder = repStor:WaitForChild("Records")

local messagingService = game:GetService("MessagingService")



while wait(10) do
	for i, v in pairs(players:GetChildren()) do
		if v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.FirstPlace.Value and v.Times.Stage1.BestTime.Value ~= 0 then
			print('player score less than first place.')
			recordsFolder.Stage1.FirstPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.FirstPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 1, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.FirstPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.SecondPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.SecondPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.SecondPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 2, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.SecondPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.ThirdPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.ThirdPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.ThirdPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 3, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.ThirdPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.FourthPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.FourthPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.FourthPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 4, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.FourthPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.FifthPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.FifthPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.FifthPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 5, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.FifthPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.SixthPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.SixthPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.SixthPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 6, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.SixthPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.SeventhPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.SeventhPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.SeventhPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 7, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.SeventhPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.EighthPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.EighthPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.EighthPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 8, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.EighthPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.NinthPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.NinthPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.NinthPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 9, v.Times.Stage1.BestTime.Value)
		elseif v.Times.Stage1.BestTime.Value > recordsFolder.Stage1.NinthPlace.Value and v.Times.Stage1.BestTime.Value < recordsFolder.Stage1.TenthPlace.Value then
			print('player score less than second place')
			recordsFolder.Stage1.TenthPlace.Value = v.Times.Stage1.BestTime.Value
			recordsFolder.Stage1.TenthPlace.Username.Value = v.Name
			recordsFolder.UpdateClients:FireAllClients(v.Name, 10, v.Times.Stage1.BestTime.Value)
		end
	end
end