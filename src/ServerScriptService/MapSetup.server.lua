--[[
	MapSetup
	Example server script for integrating CTF system with your map
	Customize this based on your actual map structure
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

-- Wait for modules to be ready
task.wait(1)

local SpawnService = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("SpawnService"))
local FlagService = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("FlagService"))
local GameManager = require(game:GetService("ServerScriptService"):WaitForChild("CTFGameManager"))

--[[
	SETUP YOUR MAP HERE:
	Modify these values based on your map structure
]]

-- Example: Register spawn locations
-- Assuming you have parts named "BlueSpawn" and "RedSpawn" in Workspace
local function setupSpawns()
	local blueSpawn = Workspace:FindFirstChild("BlueSpawn")
	local redSpawn = Workspace:FindFirstChild("RedSpawn")

	if blueSpawn then
		SpawnService:RegisterSpawn(blueSpawn, "Blue")
		print("[MapSetup] Registered Blue spawn")
	else
		print("[MapSetup] Warning: BlueSpawn not found in Workspace")
	end

	if redSpawn then
		SpawnService:RegisterSpawn(redSpawn, "Red")
		print("[MapSetup] Registered Red spawn")
	else
		print("[MapSetup] Warning: RedSpawn not found in Workspace")
	end
end

-- Example: Setup flags
-- Assuming you have parts named "BlueFlag" and "RedFlag" in Workspace
local function setupFlags()
	local blueFlag = Workspace:FindFirstChild("BlueFlag")
	local redFlag = Workspace:FindFirstChild("RedFlag")

	if blueFlag then
		FlagService:SetupFlag(blueFlag, "Blue", blueFlag.Position)
		print("[MapSetup] Setup Blue flag at", blueFlag.Position)
	else
		print("[MapSetup] Warning: BlueFlag not found in Workspace")
	end

	if redFlag then
		FlagService:SetupFlag(redFlag, "Red", redFlag.Position)
		print("[MapSetup] Setup Red flag at", redFlag.Position)
	else
		print("[MapSetup] Warning: RedFlag not found in Workspace")
	end
end

-- Example: Setup flag capture zones
-- Assumes you have parts named "BlueCaptureZone" and "RedCaptureZone"
local function setupCaptureZones()
	local blueCaptureZone = Workspace:FindFirstChild("BlueCaptureZone")
	local redCaptureZone = Workspace:FindFirstChild("RedCaptureZone")

	if blueCaptureZone then
		blueCaptureZone.CanCollide = false
		blueCaptureZone.Transparency = 0.5
		blueCaptureZone.CanTouch = true

		blueCaptureZone.Touched:Connect(function(hit)
			local humanoid = hit.Parent:FindFirstChild("Humanoid")
			if humanoid then
				local Players = game:GetService("Players")
				local player = Players:GetPlayerFromCharacter(hit.Parent)
				if player and player.Team and player.Team.Name == "Red" then
					-- Red player in Blue capture zone = Red captured Blue flag
					GameManager:OnFlagCapture(player, "Blue")
				end
			end
		end)

		print("[MapSetup] Setup Blue capture zone")
	else
		print("[MapSetup] Warning: BlueCaptureZone not found in Workspace")
	end

	if redCaptureZone then
		redCaptureZone.CanCollide = false
		redCaptureZone.Transparency = 0.5
		redCaptureZone.CanTouch = true

		redCaptureZone.Touched:Connect(function(hit)
			local humanoid = hit.Parent:FindFirstChild("Humanoid")
			if humanoid then
				local Players = game:GetService("Players")
				local player = Players:GetPlayerFromCharacter(hit.Parent)
				if player and player.Team and player.Team.Name == "Blue" then
					-- Blue player in Red capture zone = Blue captured Red flag
					GameManager:OnFlagCapture(player, "Red")
				end
			end
		end)

		print("[MapSetup] Setup Red capture zone")
	end
end

-- Execute setup
setupSpawns()
setupFlags()
setupCaptureZones()

print("[MapSetup] Map setup complete!")

--[[
	INTEGRATION INSTRUCTIONS:

	1. In Roblox Studio, create the following parts in Workspace:
	   - BlueSpawn (platform where blue team spawns)
	   - RedSpawn (platform where red team spawns)
	   - BlueFlag (the flag object for blue team)
	   - RedFlag (the flag object for red team)
	   - BlueCaptureZone (invisible zone in blue's base for capture)
	   - RedCaptureZone (invisible zone in red's base for capture)

	2. Adjust the positions and sizes to fit your map layout

	3. Optional: Add safe zones
	   ```lua
	   local SafeZone = Workspace:FindFirstChild("BlueSafeZone")
	   if SafeZone then
	       SpawnService:DefineSafeZone(SafeZone)
	   end
	   ```

	4. Optional: Spawn players at match start
	   ```lua
	   local Players = game:GetService("Players")
	   Players.PlayerAdded:Connect(function(player)
	       player.CharacterAdded:Connect(function(character)
	           SpawnService:SpawnPlayer(player)
	       end)
	   end)
	   ```
]]
