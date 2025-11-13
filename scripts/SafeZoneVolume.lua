--[[
	SafeZoneVolume Script
	
	This script should be placed in a Part that represents the safe zone volume.
	The part should have CanCollide = false and appropriate transparency.
	
	When players enter the safe zone, they are marked as being in a safe area.
	When they leave, the mark is removed.
	
	Usage:
	1. Create a Part in the base area (e.g., 40×40×20 studs)
	2. Set CanCollide to false
	3. Set Transparency to 0.5
	4. Place this script inside the Part
	5. Ensure DamageController.lua is running in ServerScriptService
--]]

local zone = script.Parent

local function onTouched(hit)
	local character = hit.Parent
	local humanoid = character:FindFirstChild("Humanoid")
	
	if humanoid then
		-- Mark character as being in safe zone
		if not character:GetAttribute("InSafeZone") then
			character:SetAttribute("InSafeZone", true)
		end
	end
end

local function onTouchEnded(hit)
	local character = hit.Parent
	local humanoid = character:FindFirstChild("Humanoid")
	
	if humanoid then
		-- Remove safe zone mark
		character:SetAttribute("InSafeZone", false)
	end
end

-- Connect touch events
zone.Touched:Connect(onTouched)
zone.TouchEnded:Connect(onTouchEnded)
