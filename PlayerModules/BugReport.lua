local repStor = game:GetService("ReplicatedStorage")
local reportBug = repStor:WaitForChild("GameItems"):WaitForChild("ReportBug")

local httpService = game:GetService("HttpService")

reportBug.OnServerEvent:Connect(function(player, text)
	if not text:match("```") or not text:match("``") then
		local Data = {
			["content"] = "```Bug Report: "..text.." Report by user: "..player.Name.." UserId: "..player.UserId.."```"
		}
		Data = httpService:JSONEncode(Data)
		httpService:PostAsync("priv", Data)
	else
		warn(player.Name.." tried to bypass filter.")
	end
end)