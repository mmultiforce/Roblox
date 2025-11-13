--[[
	FlagService
	Manages flag behavior, pickup, drop, and capture mechanics
	Handles touch detection and flag state synchronization
]]

local FlagService = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

-- Configuration
local CONFIG = {
	FLAG_CARRY_REGION_SIZE = 5,
	TOUCH_DEBOUNCE = 0.5,
	FLAG_RESET_DELAY = 5,
}

-- Flag state tracking
local flagStates = {}
local touchDebounce = {}

-- Module references (lazy-loaded to avoid circular dependencies)
local GameManager = nil
local TeamService = nil

--[[
	Initializes flag service (called after other modules are ready)
]]
function FlagService:Initialize()
	-- Lazy load modules
	GameManager = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("GameManager"))
	TeamService = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("TeamService"))

	print("[FlagService] Initialized")
end

--[[
	Sets up a flag for gameplay
	flag: Part instance (the flag model)
	teamName: "Blue" or "Red"
	basePosition: Vector3 (starting position)
]]
function FlagService:SetupFlag(flag, teamName, basePosition)
	if not flag or not teamName then
		return false
	end

	flagStates[teamName] = {
		flag = flag,
		teamName = teamName,
		basePosition = basePosition,
		isCarried = false,
		carrier = nil,
		lastPickupTime = 0,
	}

	-- Make flag touchable
	flag.CanCollide = false
	flag.CanTouch = true

	-- Setup touch detector
	local touchConnection
	touchConnection = flag.Touched:Connect(function(hit)
		if touchDebounce[teamName] and tick() - touchDebounce[teamName] < CONFIG.TOUCH_DEBOUNCE then
			return
		end

		local humanoid = hit.Parent:FindFirstChild("Humanoid")
		if not humanoid then
			return
		end

		local player = Players:GetPlayerFromCharacter(hit.Parent)
		if not player then
			return
		end

		self:OnFlagTouched(flag, player, teamName)
		touchDebounce[teamName] = tick()
	end)

	print("[FlagService] Flag setup complete: " .. teamName)
	return true
end

--[[
	Handles flag being touched by a player
]]
function FlagService:OnFlagTouched(flag, player, teamName)
	if not flagStates[teamName] then
		return false
	end

	local flagState = flagStates[teamName]

	-- Check if flag is already carried
	if flagState.isCarried then
		return false
	end

	-- Check player's team (can't pick up own flag)
	local playerTeam = TeamService:GetPlayerTeam(player)
	if playerTeam == teamName then
		return false
	end

	-- Flag pickup
	self:PickupFlag(flag, player, teamName)
	return true
end

--[[
	Picks up a flag (called when player touches it)
]]
function FlagService:PickupFlag(flag, player, teamName)
	if not flagStates[teamName] then
		return false
	end

	local flagState = flagStates[teamName]
	flagState.isCarried = true
	flagState.carrier = player.UserId
	flagState.lastPickupTime = tick()

	-- Weld flag to player's hand/arm
	self:AttachFlagToCharacter(flag, player.Character, teamName)

	-- Notify game manager
	if GameManager then
		GameManager:OnFlagPickup(player, teamName)
	end

	print("[FlagService] " .. player.Name .. " picked up " .. teamName .. " flag")
	return true
end

--[[
	Attaches flag to character for carrying
]]
function FlagService:AttachFlagToCharacter(flag, character, teamName)
	if not character:FindFirstChild("RightHand") and not character:FindFirstChild("RightUpperArm") then
		return
	end

	-- Try to attach to hand, fallback to upperarm or torso
	local attachPoint = character:FindFirstChild("RightHand") or character:FindFirstChild("RightUpperArm") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
	if not attachPoint then
		return
	end

	-- Remove existing weld if any
	if flag:FindFirstChild("Weld") then
		flag.Weld:Destroy()
	end

	-- Create weld
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = attachPoint
	weld.Part1 = flag
	weld.Parent = flag

	print("[FlagService] Flag attached to " .. character.Name)
end

--[[
	Drops a flag (called when carrier dies or leaves)
]]
function FlagService:DropFlag(teamName)
	if not flagStates[teamName] then
		return false
	end

	local flagState = flagStates[teamName]
	flagState.isCarried = false
	flagState.carrier = nil

	-- Remove weld
	if flagState.flag:FindFirstChild("Weld") then
		flagState.flag.Weld:Destroy()
	end

	-- Teleport flag back to base (will be fully reset after delay)
	flagState.flag.Position = flagState.basePosition

	-- Notify game manager
	if GameManager then
		GameManager:OnFlagDrop(teamName)
	end

	print("[FlagService] " .. teamName .. " flag dropped")
	return true
end

--[[
	Resets flag to its base position
]]
function FlagService:ResetFlag(teamName)
	if not flagStates[teamName] then
		return false
	end

	local flagState = flagStates[teamName]
	flagState.isCarried = false
	flagState.carrier = nil

	-- Remove weld
	if flagState.flag:FindFirstChild("Weld") then
		flagState.flag.Weld:Destroy()
	end

	-- Move flag to base
	flagState.flag.Position = flagState.basePosition
	flagState.flag.Anchored = true
	task.wait(0.1)
	flagState.flag.Anchored = false

	print("[FlagService] " .. teamName .. " flag reset to base")
	return true
end

--[[
	Gets flag state
]]
function FlagService:GetFlagState(teamName)
	return flagStates[teamName] or {}
end

--[[
	Checks if flag is being carried
]]
function FlagService:IsFlagCarried(teamName)
	if not flagStates[teamName] then
		return false
	end
	return flagStates[teamName].isCarried
end

--[[
	Gets flag carrier UserId
]]
function FlagService:GetFlagCarrier(teamName)
	if not flagStates[teamName] then
		return nil
	end
	return flagStates[teamName].carrier
end

return FlagService
