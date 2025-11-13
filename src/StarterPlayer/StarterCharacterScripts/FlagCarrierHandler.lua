--[[
	FlagCarrierHandler
	Client-side script attached to each player character
	Handles flag carrier detection and cleanup when player dies
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local player = Players:GetLocalPlayer()
local character = script.Parent

-- Get remote events
local onFlagPickup = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("OnFlagPickup")
local onFlagDrop = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("OnFlagDrop")

-- Track what flag this character is carrying
local carryingFlag = nil

--[[
	Updates UI when flag is picked up
]]
local function onFlagPickupEvent(playerId, teamName)
	if playerId == player.UserId then
		carryingFlag = teamName
		print("[FlagCarrierHandler] You are now carrying " .. teamName .. " flag!")
	end
end

--[[
	Updates UI when flag is dropped
]]
local function onFlagDropEvent(teamName)
	if carryingFlag == teamName then
		carryingFlag = nil
		print("[FlagCarrierHandler] You dropped " .. teamName .. " flag!")
	end
end

--[[
	Handles character death
]]
local function onCharacterDeath()
	local humanoid = character:FindFirstChild("Humanoid")
	if humanoid then
		humanoid.Died:Connect(function()
			if carryingFlag then
				onFlagDrop:FireServer(carryingFlag)
				carryingFlag = nil
			end
		end)
	end
end

-- Connect to events
onFlagPickup.OnClientEvent:Connect(onFlagPickupEvent)
onFlagDrop.OnClientEvent:Connect(onFlagDropEvent)

-- Handle death
onCharacterDeath()

-- Cleanup on respawn
script.AncestryChanged:Connect(function()
	if not script.Parent:IsDescendantOf(workspace) then
		carryingFlag = nil
	end
end)
