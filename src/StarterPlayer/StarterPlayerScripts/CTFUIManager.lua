--[[
	CTFUIManager
	Client-side UI manager for match information and events
	Displays team, score, flag status, and match state
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players:GetLocalPlayer()
local playerGui = player:WaitForChild("PlayerGui")

-- Get remote events
local onFlagPickup = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("OnFlagPickup")
local onFlagDrop = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("OnFlagDrop")
local onFlagCapture = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("OnFlagCapture")
local onScoreUpdate = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("OnScoreUpdate")
local onGameStateChange = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("OnGameStateChange")
local onMatchEnd = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("OnMatchEnd")

-- UI State
local currentGameState = {
	isActive = false,
	blueScore = 0,
	redScore = 0,
	blueFlagCarrier = nil,
	redFlagCarrier = nil,
}

--[[
	Creates the main UI screen
]]
local function createUI()
	-- Create ScreenGui
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "CTFGui"
	screenGui.ResetOnSpawn = false
	screenGui.Parent = playerGui

	-- Team display
	local teamLabel = Instance.new("TextLabel")
	teamLabel.Name = "TeamLabel"
	teamLabel.Size = UDim2.new(0, 200, 0, 50)
	teamLabel.Position = UDim2.new(0, 10, 0, 10)
	teamLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	teamLabel.BackgroundTransparency = 0.3
	teamLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	teamLabel.TextSize = 18
	teamLabel.Font = Enum.Font.GothamBold
	teamLabel.Parent = screenGui

	-- Score display
	local scoreLabel = Instance.new("TextLabel")
	scoreLabel.Name = "ScoreLabel"
	scoreLabel.Size = UDim2.new(0, 300, 0, 80)
	scoreLabel.Position = UDim2.new(0.5, -150, 0, 10)
	scoreLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	scoreLabel.BackgroundTransparency = 0.3
	scoreLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	scoreLabel.TextSize = 32
	scoreLabel.Font = Enum.Font.GothamBold
	scoreLabel.TextXAlignment = Enum.TextXAlignment.Center
	scoreLabel.TextYAlignment = Enum.TextYAlignment.Center
	scoreLabel.Parent = screenGui

	-- Flag status display
	local flagStatusLabel = Instance.new("TextLabel")
	flagStatusLabel.Name = "FlagStatusLabel"
	flagStatusLabel.Size = UDim2.new(0, 250, 0, 100)
	flagStatusLabel.Position = UDim2.new(1, -260, 0, 10)
	flagStatusLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	flagStatusLabel.BackgroundTransparency = 0.3
	flagStatusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	flagStatusLabel.TextSize = 14
	flagStatusLabel.Font = Enum.Font.Gotham
	flagStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
	flagStatusLabel.TextYAlignment = Enum.TextYAlignment.Top
	flagStatusLabel.TextWrapped = true
	flagStatusLabel.Padding = UDim.new(0, 10)
	flagStatusLabel.Parent = screenGui

	-- Match status label
	local statusLabel = Instance.new("TextLabel")
	statusLabel.Name = "StatusLabel"
	statusLabel.Size = UDim2.new(0, 300, 0, 50)
	statusLabel.Position = UDim2.new(0.5, -150, 1, -60)
	statusLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	statusLabel.BackgroundTransparency = 0.3
	statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	statusLabel.TextSize = 16
	statusLabel.Font = Enum.Font.Gotham
	statusLabel.TextXAlignment = Enum.TextXAlignment.Center
	statusLabel.TextYAlignment = Enum.TextYAlignment.Center
	statusLabel.Parent = screenGui

	return {
		screenGui = screenGui,
		teamLabel = teamLabel,
		scoreLabel = scoreLabel,
		flagStatusLabel = flagStatusLabel,
		statusLabel = statusLabel,
	}
end

--[[
	Updates UI with current state
]]
local function updateUI(ui)
	local playerTeam = player.Team and player.Team.Name or "None"
	ui.teamLabel.Text = "Team: " .. playerTeam

	ui.scoreLabel.Text = currentGameState.blueScore .. " : " .. currentGameState.redScore

	local flagStatus = "Blue Flag: "
	if currentGameState.blueFlagCarrier then
		flagStatus = flagStatus .. "CARRIED\n"
	else
		flagStatus = flagStatus .. "BASE\n"
	end

	flagStatus = flagStatus .. "Red Flag: "
	if currentGameState.redFlagCarrier then
		flagStatus = flagStatus .. "CARRIED"
	else
		flagStatus = flagStatus .. "BASE"
	end

	ui.flagStatusLabel.Text = flagStatus

	if currentGameState.isActive then
		ui.statusLabel.Text = "MATCH ACTIVE"
		ui.statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
	else
		ui.statusLabel.Text = "MATCH WAITING"
		ui.statusLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
	end
end

--[[
	Handles flag pickup event
]]
local function onFlagPickupHandler(playerId, teamName)
	currentGameState[teamName:lower() .. "FlagCarrier"] = playerId
	print("🚩 " .. Players:GetPlayerByUserId(playerId).Name .. " picked up " .. teamName .. " flag!")
end

--[[
	Handles flag drop event
]]
local function onFlagDropHandler(teamName)
	currentGameState[teamName:lower() .. "FlagCarrier"] = nil
	print("📍 " .. teamName .. " flag dropped!")
end

--[[
	Handles flag capture event
]]
local function onFlayCaptureHandler(playerId, flagTeam, captureTeam, blueScore, redScore)
	local player = Players:GetPlayerByUserId(playerId)
	print("⭐ " .. player.Name .. " (" .. captureTeam .. ") captured " .. flagTeam .. " flag!")
	currentGameState.blueScore = blueScore
	currentGameState.redScore = redScore
end

--[[
	Handles score update
]]
local function onScoreUpdateHandler(blueScore, redScore)
	currentGameState.blueScore = blueScore
	currentGameState.redScore = redScore
end

--[[
	Handles game state change
]]
local function onGameStateChangeHandler(gameState)
	currentGameState = gameState
	print("[CTFUIManager] Game state updated")
end

--[[
	Handles match end
]]
local function onMatchEndHandler(winner, winningScore)
	print("🏆 MATCH ENDED! " .. winner .. " team wins with " .. winningScore .. " captures!")
end

-- Initialize UI
local ui = createUI()

-- Connect to events
onFlagPickup.OnClientEvent:Connect(onFlagPickupHandler)
onFlagDrop.OnClientEvent:Connect(onFlagDropHandler)
onFlagCapture.OnClientEvent:Connect(onFlayCaptureHandler)
onScoreUpdate.OnClientEvent:Connect(onScoreUpdateHandler)
onGameStateChange.OnClientEvent:Connect(onGameStateChangeHandler)
onMatchEnd.OnClientEvent:Connect(onMatchEndHandler)

-- Update UI every frame
game:GetService("RunService").RenderStepped:Connect(function()
	updateUI(ui)
end)
