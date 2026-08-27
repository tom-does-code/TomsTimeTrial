local enableAdminUI = game.ReplicatedStorage:WaitForChild("AdminConfigs"):WaitForChild("EnableAdminUI")
local textService = game:GetService("TextService")

local messageService = game:GetService("MessagingService")
local sendMessage = game.ReplicatedStorage:WaitForChild("GlobalAnnouncements"):WaitForChild("SendMessage")
local recieveMessage = game.ReplicatedStorage:WaitForChild("GlobalAnnouncements"):WaitForChild("RecieveMessage")

local adminList = require(game.ServerStorage.AdminList)
local names = adminList.Names
local filteredText

local httpService = game:GetService("HttpService")
local createSystemMessageUI = game:GetService("ServerStorage"):WaitForChild("CreateSystemMessage")

messageService:SubscribeAsync("GlobalAnnouncement", function(message)
	local Data = {
		["content"] = "```Global Announcement: "..message.Data.."```"
	}
	
	Data = httpService:JSONEncode(Data)
	httpService:PostAsync("priv", Data)
	sendMessage:FireAllClients(message.Data)
end)


recieveMessage.OnServerEvent:Connect(function(player, message)
	local success, err = pcall(function()
		local filtered = textService:FilterStringAsync(message, player.UserId)
		filteredText = filtered:GetNonChatStringForBroadcastAsync()
	end)
	messageService:PublishAsync("GlobalAnnouncement", filteredText)
end)

enableAdminUI.OnServerEvent:Connect(function(player, status)
	if player.Name == names.Name1 or player.Name == names.Name2 or player.Name == names.Name3 or player.Name == names.Name4 then
		if status == "Enable" then
			local UIClone = createSystemMessageUI:Clone()
			UIClone.Parent = player.PlayerGui
		elseif status == "Disable" then
			player.PlayerGui:WaitForChild("CreateSystemMessage"):Destroy()
		end
	elseif not player.Name == names.Name1 or not player.Name == names.Name2 or not player.Name == names.Name3 or not player.Name == names.Name4 then
		warn("Unknown player tried to access admin panel.")
		player:Kick("Exploiting")
	end
end)
