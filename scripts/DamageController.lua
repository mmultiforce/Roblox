--[[
	DamageController Script
	
	This script manages damage in safe zones. Place it in ServerScriptService.
	
	Features:
	- Prevents damage when players are in safe zones
	- Works with attributes set by SafeZoneVolume.lua scripts
	- Initializes safe zone state for new characters
	
	Setup:
	1. Place this script in ServerScriptService
	2. Ensure SafeZoneVolume.lua scripts are in safe zone parts
	3. Script will automatically handle all players and characters
--]]

local Players = game:GetService("Players")

local function preventDamageInSafeZone(humanoid, character)
	-- Store original TakeDamage method
	local originalTakeDamage = humanoid.TakeDamage
	
	-- Override TakeDamage to check safe zone status
	function humanoid:TakeDamage(damage)
		-- If player is not in safe zone, take damage normally
		if not character:GetAttribute("InSafeZone") then
			originalTakeDamage(humanoid, damage)
		end
		-- If in safe zone, damage is ignored (no action taken)
	end
end

-- Handle new players joining
Players.PlayerAdded:Connect(function(player)
	-- Handle new characters when player spawns
	player.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid")
		
		-- Initialize safe zone state
		character:SetAttribute("InSafeZone", false)
		
		-- Set up damage prevention
		preventDamageInSafeZone(humanoid, character)
	end)
end)

-- Handle players who were already in server when script loaded
for _, player in pairs(Players:GetPlayers()) do
	if player.Character then
		local character = player.Character
		local humanoid = character:FindFirstChild("Humanoid")
		
		if humanoid then
			character:SetAttribute("InSafeZone", false)
			preventDamageInSafeZone(humanoid, character)
		end
	end
end
