--[[
    CTFGameManager
    Main server-side game manager for Capture the Flag
    Handles match initialization, team management, scoring, and win conditions
]]

local GameManager = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Configuration
local CONFIG = {
    MAX_TEAM_SIZE = 8,
    WINS_NEEDED = 5,
    FLAG_RESET_DELAY = 5,
    SPAWN_SAFETY_DURATION = 3,
}

-- Game state
local gameState = {
    isActive = false,
    blueScore = 0,
    redScore = 0,
    blueFlagCaptured = false,
    redFlagCaptured = false,
    blueFlagCarrier = nil,
    redFlagCarrier = nil,
}

-- Wait for modules folder
local modulesFolder = ReplicatedStorage:WaitForChild("Modules")

-- Initialize team module (lazy load)
local TeamService = nil

local function getTeamService()
    if TeamService == nil then
        local teamServiceModule = modulesFolder:FindFirstChild("TeamService")
        if teamServiceModule then
            TeamService = require(teamServiceModule)
        end
    end
    return TeamService
end

-- Get RemoteEvents (lazy load)
local remoteEventsFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
local onFlagPickup = nil
local onFlagDrop = nil
local onFlagCapture = nil
local onScoreUpdate = nil
local onGameStateChange = nil
local onMatchEnd = nil

local function getRemoteEvents()
    if onFlagPickup == nil then
        onFlagPickup = remoteEventsFolder:FindFirstChild("OnFlagPickup") or Instance.new("RemoteEvent")
        if onFlagPickup.Parent == nil then onFlagPickup.Name = "OnFlagPickup" onFlagPickup.Parent = remoteEventsFolder end
    end
    if onFlagDrop == nil then
        onFlagDrop = remoteEventsFolder:FindFirstChild("OnFlagDrop") or Instance.new("RemoteEvent")
        if onFlagDrop.Parent == nil then onFlagDrop.Name = "OnFlagDrop" onFlagDrop.Parent = remoteEventsFolder end
    end
    if onFlagCapture == nil then
        onFlagCapture = remoteEventsFolder:FindFirstChild("OnFlagCapture") or Instance.new("RemoteEvent")
        if onFlagCapture.Parent == nil then onFlagCapture.Name = "OnFlagCapture" onFlagCapture.Parent = remoteEventsFolder end
    end
    if onScoreUpdate == nil then
        onScoreUpdate = remoteEventsFolder:FindFirstChild("OnScoreUpdate") or Instance.new("RemoteEvent")
        if onScoreUpdate.Parent == nil then onScoreUpdate.Name = "OnScoreUpdate" onScoreUpdate.Parent = remoteEventsFolder end
    end
    if onGameStateChange == nil then
        onGameStateChange = remoteEventsFolder:FindFirstChild("OnGameStateChange") or Instance.new("RemoteEvent")
        if onGameStateChange.Parent == nil then onGameStateChange.Name = "OnGameStateChange" onGameStateChange.Parent = remoteEventsFolder end
    end
    if onMatchEnd == nil then
        onMatchEnd = remoteEventsFolder:FindFirstChild("OnMatchEnd") or Instance.new("RemoteEvent")
        if onMatchEnd.Parent == nil then onMatchEnd.Name = "OnMatchEnd" onMatchEnd.Parent = remoteEventsFolder end
    end
end

--[[
    Initializes the game match with team balancing
]]
function GameManager:InitializeMatch()
    if self:IsMatchActive() then
        return false, "Match already in progress"
    end

    getRemoteEvents()
    local TS = getTeamService()

    gameState.isActive = true
    gameState.blueScore = 0
    gameState.redScore = 0
    gameState.blueFlagCaptured = false
    gameState.redFlagCaptured = false
    gameState.blueFlagCarrier = nil
    gameState.redFlagCarrier = nil

    -- Balance teams
    if TS then
        TS:BalanceTeams()
    end

    -- Broadcast game state
    if onGameStateChange then
        onGameStateChange:FireAllClients(gameState)
    end

    print("[CTFGameManager] Match initialized")
    return true
end

--[[
    Ends the current match and determines winner
]]
function GameManager:EndMatch()
    getRemoteEvents()
    gameState.isActive = false
    local winner = nil
    local winningScore = 0

    if gameState.blueScore > gameState.redScore then
        winner = "Blue"
        winningScore = gameState.blueScore
    else
        winner = "Red"
        winningScore = gameState.redScore
    end

    if onMatchEnd then
        onMatchEnd:FireAllClients(winner, winningScore)
    end
    print("[CTFGameManager] Match ended. Winner: " .. winner .. " with " .. winningScore .. " captures")
    return winner
end

--[[
    Handles a player picking up a flag
    player: Player instance
    flagTeam: "Blue" or "Red"
]]
function GameManager:OnFlagPickup(player, flagTeam)
    if not self:IsMatchActive() or not player or not player.Character then
        return false
    end

    getRemoteEvents()
    local TS = getTeamService()

    -- Verify player's team
    local playerTeam = TS:GetPlayerTeam(player)
    if playerTeam == flagTeam then
        -- Can't pick up own flag
        return false
    end

    -- Set flag carrier
    if flagTeam == "Blue" then
        if gameState.blueFlagCarrier then
            -- Flag already being carried
            return false
        end
        gameState.blueFlagCarrier = player.UserId
        gameState.blueFlagCaptured = true
    else
        if gameState.redFlagCarrier then
            -- Flag already being carried
            return false
        end
        gameState.redFlagCarrier = player.UserId
        gameState.redFlagCaptured = true
    end

    -- Broadcast flag pickup
    if onFlagPickup then
        onFlagPickup:FireAllClients(player.UserId, flagTeam)
    end
    print("[CTFGameManager] " .. player.Name .. " picked up " .. flagTeam .. " flag")
    return true
end

--[[
    Handles a flag being dropped (flag carrier left game or died)
    flagTeam: "Blue" or "Red"
]]
function GameManager:OnFlagDrop(flagTeam)
    if not self:IsMatchActive() then
        return
    end

    getRemoteEvents()

    if flagTeam == "Blue" then
        gameState.blueFlagCarrier = nil
        gameState.blueFlagCaptured = false
    else
        gameState.redFlagCarrier = nil
        gameState.redFlagCaptured = false
    end

    -- Broadcast flag drop and schedule reset
    if onFlagDrop then
        onFlagDrop:FireAllClients(flagTeam)
    end
    print("[CTFGameManager] " .. flagTeam .. " flag dropped - resetting in " .. CONFIG.FLAG_RESET_DELAY .. "s")

    task.delay(CONFIG.FLAG_RESET_DELAY, function()
        if not gameState.isActive then return end
        self:ResetFlag(flagTeam)
    end)
end

--[[
    Resets a flag to its starting position
    flagTeam: "Blue" or "Red"
]]
function GameManager:ResetFlag(flagTeam)
    if flagTeam == "Blue" then
        gameState.blueFlagCaptured = false
    else
        gameState.redFlagCaptured = false
    end

    print("[CTFGameManager] " .. flagTeam .. " flag reset to base")
end

--[[
    Handles flag capture (flag carrier enters enemy base)
    player: Player instance (flag carrier)
    flagTeam: "Blue" or "Red" (team whose flag was captured)
]]
function GameManager:OnFlagCapture(player, flagTeam)
    if not self:IsMatchActive() or not player then
        return false
    end

    getRemoteEvents()
    local TS = getTeamService()

    -- Verify player's team
    local playerTeam = TS:GetPlayerTeam(player)
    if playerTeam == flagTeam then
        -- Can't capture own flag
        return false
    end

    -- Verify player is actually carrying the flag
    if flagTeam == "Blue" and gameState.blueFlagCarrier ~= player.UserId then
        return false
    elseif flagTeam == "Red" and gameState.redFlagCarrier ~= player.UserId then
        return false
    end

    -- Increment score
    if playerTeam == "Blue" then
        gameState.blueScore = gameState.blueScore + 1
    else
        gameState.redScore = gameState.redScore + 1
    end

    -- Reset flag
    self:OnFlagDrop(flagTeam)

    -- Broadcast capture
    if onFlagCapture then
        onFlagCapture:FireAllClients(player.UserId, flagTeam, playerTeam, gameState.blueScore, gameState.redScore)
    end
    print("[CTFGameManager] " .. player.Name .. " (" .. playerTeam .. ") captured " .. flagTeam .. " flag!")
    print("[CTFGameManager] Score - Blue: " .. gameState.blueScore .. " | Red: " .. gameState.redScore)

    -- Check for win condition
    if gameState.blueScore >= CONFIG.WINS_NEEDED then
        self:EndMatch()
        return true
    elseif gameState.redScore >= CONFIG.WINS_NEEDED then
        self:EndMatch()
        return true
    end

    -- Update score for all clients
    if onScoreUpdate then
        onScoreUpdate:FireAllClients(gameState.blueScore, gameState.redScore)
    end

    return true
end

--[[
    Handles player removing flag when they're tackled/killed
    player: Player instance
]]
function GameManager:OnPlayerRemovingFlag(player)
    if not self:IsMatchActive() then
        return
    end

    if gameState.blueFlagCarrier == player.UserId then
        self:OnFlagDrop("Blue")
    elseif gameState.redFlagCarrier == player.UserId then
        self:OnFlagDrop("Red")
    end
end

--[[
    Checks if match is currently active
]]
function GameManager:IsMatchActive()
    return gameState.isActive
end

--[[
    Gets current game state
]]
function GameManager:GetGameState()
    return {
        isActive = gameState.isActive,
        blueScore = gameState.blueScore,
        redScore = gameState.redScore,
        blueFlagCaptured = gameState.blueFlagCaptured,
        redFlagCaptured = gameState.redFlagCaptured,
        blueFlagCarrier = gameState.blueFlagCarrier,
        redFlagCarrier = gameState.redFlagCarrier,
    }
end

--[[
    Gets match configuration
]]
function GameManager:GetConfig()
    return CONFIG
end

-- Handle players leaving
Players.PlayerRemoving:Connect(function(player)
    GameManager:OnPlayerRemovingFlag(player)
end)

-- Return module for other scripts to use
return GameManager
