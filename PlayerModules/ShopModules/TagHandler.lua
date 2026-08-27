local chatService = require(game.ServerScriptService:WaitForChild("ChatServiceRunner"):WaitForChild("ChatService"))
local mps = game:GetService("MarketplaceService")

local chatService = require(game.ServerScriptService:WaitForChild("ChatServiceRunner"):WaitForChild("ChatService"))

local repStor = game:GetService("ReplicatedStorage")

local chatTagEvent = repStor:WaitForChild("ShopConfigs").PlayerOwnsVIP

local function changeTag(player, text, color)
	if text ~= "CONTENTCREATOR" then
		local tags = {
			TagText = text
		}
		local speaker = chatService:GetSpeaker(player.Name)
		speaker:SetExtraData("Tags", {{TagText = text, TagColor = color}})

		speaker:SetExtraData("ChatColor", color)
	else
		local tags = {
			TagText = "CONTENT CREATOR"
		}
		local speaker = chatService:GetSpeaker(player.Name)
		speaker:SetExtraData("Tags", {{TagText = "CONTENT CREATOR", TagColor = color}})

		speaker:SetExtraData("ChatColor", color)
	end
end

chatTagEvent.OnServerEvent:Connect(function(player, text)
	if text == "VIP" then
		if mps:UserOwnsGamePassAsync(player.UserId, 25601856) then
			changeTag(player, text, Color3.fromRGB(255, 247, 0))
		end
	elseif text == "MEMBER" then
		if player:IsInGroup(7425784) then
			changeTag(player, text, Color3.fromRGB(76, 255, 0))
		end
	elseif text == "EPIC" then
		if player.BackpackItems.EpicChatTag.Value == true then
			changeTag(player, text, Color3.fromRGB(0, 255, 255)) 
		end
	elseif text == "TESTER" then
		if player:GetRoleInGroup(7425784, 5) and player:IsInGroup(7425784) then
			changeTag(player, text, Color3.fromRGB(53, 255, 137))
		end
	elseif text == "SANTA" then
		if player.BackpackItems.SantaChatTag.Value == true then
			changeTag(player, text, Color3.fromRGB(255, 0, 0))
		end
	elseif text == "SNOWMAN" then
		if player.BackpackItems.SnowmanChatTag.Value == true then
			changeTag(player, text, Color3.fromRGB(85, 79, 255))
		end
	elseif text == "CONTENTCREATOR" then
		if player.ContentCreator.Value == true then
			changeTag(player, text, Color3.fromRGB(0, 234, 255))
		end
	elseif text == "MODERATOR" then
		if player.Moderator.Value == true then
			changeTag(player, text, Color3.fromRGB(244, 255, 33))
		end
	elseif text == "ADMIN" then
		if player.Admin.Value == true then
			changeTag(player, text, Color3.fromRGB(255, 41, 137))
		end
	end
end)

