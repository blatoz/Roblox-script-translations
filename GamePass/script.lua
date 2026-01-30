local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")

local ToolPasses = {
	["Sword"] = 1176500542, -- Eszköznév = GamePassId De annak léteznie kell
	["LaserGun"] = 222222222,
	["GrappleHook"] = 333333333,
}

local function giveTool(player, toolName)
	if player.Backpack:FindFirstChild(toolName)
		or (player.Character and player.Character:FindFirstChild(toolName)) then
		return
	end

	local tool = ServerStorage:FindFirstChild("tools"):FindFirstChild(toolName)
	if tool then
		tool:Clone().Parent = player.Backpack
	end
end

local function checkPlayerTools(player)
	for toolName, passId in pairs(ToolPasses) do
		local success, ownsPass = pcall(function()
			return MarketplaceService:UserOwnsGamePassAsync(player.UserId, passId)
		end)

		if success and ownsPass then
			giveTool(player, toolName)
		end
	end
end

for _, player in pairs(Players:GetPlayers()) do
	checkPlayerTools(player)
end

Players.PlayerAdded:Connect(checkPlayerTools)

-- Vásárlások Kezeláse
MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(player, passId, purchased)
	if not purchased then return end

	for toolName, toolPassId in pairs(ToolPasses) do
		if passId == toolPassId then
			giveTool(player, toolName)
			break
		end
	end
end)
