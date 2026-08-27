local repStor = game:GetService("ReplicatedStorage")

local giveTagEvent = repStor:WaitForChild("AdminConfigs"):WaitForChild("GiveChatTag")

local players = game:GetService("Players")

local adminModule = require(game:GetService("ServerStorage"):WaitForChild("AdminList"))
local adminNames = adminModule.Names

local httpService = game:GetService("HttpService")
local chatService = require(game.ServerScriptService:WaitForChild("ChatServiceRunner"):WaitForChild("ChatService"))

giveTagEvent.OnServerEvent:Connect(function(player, playerToGiveTag, tagName, tag_type)
	if string.lower(tag_type) == "give" then
		if player.Name == adminNames.Name1 or player.Name == adminNames.Name2 or player.Name == adminNames.Name3 or player.Name == adminNames.Name4 then
			if players:FindFirstChild(playerToGiveTag) then
				if string.lower(tagName) == "contentcreator" or string.lower(tagName) == "content creator" then
					players:FindFirstChild(playerToGiveTag).ContentCreator.Value = true
				elseif string.lower(tagName) == "moderator" then
					players:FindFirstChild(playerToGiveTag).Moderator.Value = true
				elseif string.lower(tagName) == "admin" then
					players:FindFirstChild(playerToGiveTag).Admin.Value = true
				end
				local Data = {
					["content"] = "```Player given tag: "..game.Players:FindFirstChild(playerToGiveTag).Name.." Tag Content: "..string.lower(tagName).." Given By: "..player.Name.."```"
				}
				local plrNew = game.Players:FindFirstChild(playerToGiveTag)
				giveTagEvent:FireClient(plrNew, tagName, player.Name, tag_type)
				Data = httpService:JSONEncode(Data)
				httpService:PostAsync("https://hooks.hyra.io/api/webhooks/912049701174513684/mVvVUOmFx4L5c30y2ZDsQ6TbU4Dcj-7Rmzgyi2g40ZEksIQu1J02sILAqV0g6okKkrnS", Data)
			end
		else
			warn("Exploiter tried to give player tag, player name: "..player.Name)
			player:Kick("Exploiting")
		end
	elseif string.lower(tag_type) == "remove" then
		if player.Name == adminNames.Name1 or player.Name == adminNames.Name2 or player.Name == adminNames.Name3 or player.Name == adminNames.Name4 then
			if players:FindFirstChild(playerToGiveTag) then
				if string.lower(tagName) == "contentcreator" or string.lower(tagName) == "content creator" then
					players:FindFirstChild(playerToGiveTag).ContentCreator.Value = false
				elseif string.lower(tagName) == "moderator" then
					players:FindFirstChild(playerToGiveTag).Moderator.Value = false
				elseif string.lower(tagName) == "admin" then
					players:FindFirstChild(playerToGiveTag).Admin.Value = false
				end
				local Data = {
					["content"] = "```Player tag was removed: "..game.Players:FindFirstChild(playerToGiveTag).Name.." Tag Type: "..string.lower(tagName).." Removed By: "..player.Name.."```"
				}
				local plrNew = game.Players:FindFirstChild(playerToGiveTag)
				giveTagEvent:FireClient(plrNew, tagName, player.Name, string.lower(tag_type))
				Data = httpService:JSONEncode(Data)
				httpService:PostAsync("https://hooks.hyra.io/api/webhooks/912049701174513684/mVvVUOmFx4L5c30y2ZDsQ6TbU4Dcj-7Rmzgyi2g40ZEksIQu1J02sILAqV0g6okKkrnS", Data)
				local speaker = chatService:GetSpeaker(plrNew.Name)
				speaker:SetExtraData("Tags")
				speaker:SetExtraData("ChatColor", Color3.fromRGB(255,255,255))
			end
		else
			warn("Exploiter tried to give player tag, player name: "..player.Name)
			player:Kick("Exploiting")
		end
	end
end)