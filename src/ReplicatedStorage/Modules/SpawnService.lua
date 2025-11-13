--[[
	SpawnService
	Manages player spawn locations with team-specific and safe-zone handling
]]

local SpawnService = {}
local Teams = game:GetService("Teams")

-- Configuration
local CONFIG = {
	SPAWN_SAFETY_DURATION = 3,
	SPAWN_REGION_RADIUS = 20,
}

-- Spawn configuration
local spawnLocations = {
	Blue = {},
	Red = {},
}

-- Spawn safety tracking
local spawnProtection = {}

--[[
	Registers a spawn location for a team
	spawnPart: Part instance
	teamName: "Blue" or "Red"
]]
function SpawnService:RegisterSpawn(spawnPart, teamName)
	if not spawnLocations[teamName] then
		spawnLocations[teamName] = {}
	end

	table.insert(spawnLocations[teamName], spawnPart)
	print("[SpawnService] Registered spawn for " .. teamName .. " team")
	return true
end

--[[
	Gets a spawn location for a player (randomly selected from team spawns)
]]
function SpawnService:GetSpawnLocation(teamName)
	if not spawnLocations[teamName] or #spawnLocations[teamName] == 0 then
		warn("[SpawnService] No spawn locations registered for " .. teamName)
		return nil
	end

	local randomSpawn = spawnLocations[teamName][math.random(#spawnLocations[teamName])]
	return randomSpawn.Position + Vector3.new(0, 3, 0)
end

--[[
	Spawns a player at appropriate location
]]
function SpawnService:SpawnPlayer(player)
	if not player.Character then
		return false
	end

	local teamName = player.Team and player.Team.Name or nil
	if not teamName then
		return false
	end

	-- Get spawn location
	local spawnPosition = self:GetSpawnLocation(teamName)
	if not spawnPosition then
		return false
	end

	-- Move character to spawn
	local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
	if rootPart then
		rootPart.CFrame = CFrame.new(spawnPosition)
	end

	-- Grant spawn protection
	self:GrantSpawnProtection(player)

	print("[SpawnService] Spawned " .. player.Name .. " at " .. teamName .. " spawn")
	return true
end

--[[
	Grants temporary spawn protection to prevent early elimination
]]
function SpawnService:GrantSpawnProtection(player)
	spawnProtection[player.UserId] = {
		startTime = tick(),
		duration = CONFIG.SPAWN_SAFETY_DURATION,
	}

	-- Make player invulnerable temporarily
	if player.Character then
		for _, part in ipairs(player.Character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
				part.CanTouch = false
			end
		end
	end

	-- Remove protection after duration
	task.delay(CONFIG.SPAWN_SAFETY_DURATION, function()
		self:RemoveSpawnProtection(player)
	end)

	print("[SpawnService] Spawn protection granted to " .. player.Name .. " for " .. CONFIG.SPAWN_SAFETY_DURATION .. "s")
end

--[[
	Removes spawn protection from player
]]
function SpawnService:RemoveSpawnProtection(player)
	if not player or not player.Character then
		return
	end

	spawnProtection[player.UserId] = nil

	-- Restore collision
	for _, part in ipairs(player.Character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = true
			part.CanTouch = true
		end
	end

	print("[SpawnService] Spawn protection removed from " .. player.Name)
end

--[[
	Checks if player has spawn protection
]]
function SpawnService:HasSpawnProtection(player)
	if not spawnProtection[player.UserId] then
		return false
	end

	local protection = spawnProtection[player.UserId]
	if tick() - protection.startTime > protection.duration then
		spawnProtection[player.UserId] = nil
		return false
	end

	return true
end

--[[
	Defines a safe-zone region (no combat/capturing)
	Returns function to check if position is in zone
]]
function SpawnService:DefineSafeZone(regionPart)
	if not regionPart then
		return nil
	end

	return function(position)
		local regionPos = regionPart.Position
		local regionSize = regionPart.Size / 2
		local relativePos = position - regionPos

		-- Check if position is within region bounds
		return math.abs(relativePos.X) <= regionSize.X and
			math.abs(relativePos.Y) <= regionSize.Y and
			math.abs(relativePos.Z) <= regionSize.Z
	end
end

--[[
	Gets spawn configuration
]]
function SpawnService:GetConfig()
	return CONFIG
end

return SpawnService
