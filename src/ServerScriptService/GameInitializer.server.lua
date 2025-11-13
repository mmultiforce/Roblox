--[[
	GameInitializer
	Sets up the CTF game on server startup
	Initializes modules, remote events, and match
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

-- Create module folder if it doesn't exist
if not ReplicatedStorage:FindFirstChild("Modules") then
	local modulesFolder = Instance.new("Folder")
	modulesFolder.Name = "Modules"
	modulesFolder.Parent = ReplicatedStorage
end

-- Create RemoteEvents folder if it doesn't exist
if not ReplicatedStorage:FindFirstChild("RemoteEvents") then
	local remoteEventsFolder = Instance.new("Folder")
	remoteEventsFolder.Name = "RemoteEvents"
	remoteEventsFolder.Parent = ReplicatedStorage
end

-- Create required RemoteEvents
local remoteEventNames = {
	"OnFlagPickup",
	"OnFlagDrop",
	"OnFlagCapture",
	"OnScoreUpdate",
	"OnGameStateChange",
	"OnMatchEnd",
}

local remoteEventsFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
for _, eventName in ipairs(remoteEventNames) do
	if not remoteEventsFolder:FindFirstChild(eventName) then
		local remoteEvent = Instance.new("RemoteEvent")
		remoteEvent.Name = eventName
		remoteEvent.Parent = remoteEventsFolder
		print("[GameInitializer] Created RemoteEvent: " .. eventName)
	end
end

-- Wait for modules to be available and initialize
local modulesFolder = ReplicatedStorage:WaitForChild("Modules")

-- Load TeamService
local teamService = require(modulesFolder:FindFirstChild("TeamService") or script.Parent.Parent:FindFirstChild("TeamService"))
print("[GameInitializer] TeamService loaded")

-- Initialize teams
teamService:InitializeTeams()

-- Load CTFGameManager
local gameManager = require(ServerScriptService:WaitForChild("CTFGameManager"))
print("[GameInitializer] CTFGameManager loaded")

-- Start match after a short delay to let players join
task.wait(2)
gameManager:InitializeMatch()

print("[GameInitializer] CTF Game initialized successfully!")
