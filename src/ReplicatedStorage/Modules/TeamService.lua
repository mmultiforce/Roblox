--[[
	TeamService
	Manages team creation, balancing, and player assignments
	Supports Blue/Red teams with 8-player caps and automatic balancing
]]

local TeamService = {}
local Teams = game:GetService("Teams")
local Players = game:GetService("Players")

-- Configuration
local CONFIG = {
	MAX_TEAM_SIZE = 8,
	TEAM_NAMES = { "Blue", "Red" },
	TEAM_COLORS = {
		Blue = Color3.fromRGB(0, 0, 255),
		Red = Color3.fromRGB(255, 0, 0),
	},
}

-- Track player team assignments
local playerTeams = {}

--[[
	Initializes teams if they don't exist
]]
function TeamService:InitializeTeams()
	for _, teamName in ipairs(CONFIG.TEAM_NAMES) do
		if not Teams:FindFirstChild(teamName) then
			local newTeam = Instance.new("Team")
			newTeam.Name = teamName
			newTeam.TeamColor = BrickColor.new(CONFIG.TEAM_COLORS[teamName])
			newTeam.Parent = Teams
			print("[TeamService] Created team: " .. teamName)
		end
	end
end

--[[
	Gets or creates a team by name
]]
function TeamService:GetTeam(teamName)
	return Teams:FindFirstChild(teamName)
end

--[[
	Gets the team a player belongs to ("Blue" or "Red")
]]
function TeamService:GetPlayerTeam(player)
	if player.Team then
		return player.Team.Name
	end
	return nil
end

--[[
	Adds a player to a specific team
]]
function TeamService:AddPlayerToTeam(player, teamName)
	local team = self:GetTeam(teamName)
	if not team then
		warn("[TeamService] Team not found: " .. teamName)
		return false
	end

	player.Team = team
	playerTeams[player.UserId] = teamName
	print("[TeamService] Added " .. player.Name .. " to " .. teamName .. " team")
	return true
end

--[[
	Balances teams by distributing players evenly
]]
function TeamService:BalanceTeams()
	self:InitializeTeams()

	-- Get teams
	local blueTeam = self:GetTeam("Blue")
	local redTeam = self:GetTeam("Red")

	-- Clear all teams
	for _, player in ipairs(Players:GetPlayers()) do
		player.Team = nil
	end

	-- Get all players and shuffle
	local allPlayers = Players:GetPlayers()
	local shuffled = self:_ShuffleTable(allPlayers)

	-- Distribute players evenly
	for i, player in ipairs(shuffled) do
		if i % 2 == 1 then
			self:AddPlayerToTeam(player, "Blue")
		else
			self:AddPlayerToTeam(player, "Red")
		end
	end

	print("[TeamService] Teams balanced: Blue=" .. #blueTeam:GetPlayers() .. " | Red=" .. #redTeam:GetPlayers())
end

--[[
	Gets all players on a team
]]
function TeamService:GetTeamPlayers(teamName)
	local team = self:GetTeam(teamName)
	if not team then
		return {}
	end
	return team:GetPlayers()
end

--[[
	Gets team size (number of players)
]]
function TeamService:GetTeamSize(teamName)
	return #self:GetTeamPlayers(teamName)
end

--[[
	Checks if a team is at max capacity
]]
function TeamService:IsTeamFull(teamName)
	return self:GetTeamSize(teamName) >= CONFIG.MAX_TEAM_SIZE
end

--[[
	Gets the team with fewer players (for joining new players)
]]
function TeamService:GetSmallestTeam()
	local blueSize = self:GetTeamSize("Blue")
	local redSize = self:GetTeamSize("Red")

	if blueSize <= redSize then
		return "Blue"
	else
		return "Red"
	end
end

--[[
	Removes a player from their team
]]
function TeamService:RemovePlayerFromTeam(player)
	playerTeams[player.UserId] = nil
	player.Team = nil
end

--[[
	Gets configuration
]]
function TeamService:GetConfig()
	return CONFIG
end

--[[
	Internal: Shuffles a table randomly
]]
function TeamService:_ShuffleTable(tbl)
	local shuffled = {}
	for _, v in ipairs(tbl) do
		table.insert(shuffled, v)
	end

	for i = #shuffled, 2, -1 do
		local j = math.random(i)
		shuffled[i], shuffled[j] = shuffled[j], shuffled[i]
	end

	return shuffled
end

-- Initialize teams on startup
TeamService:InitializeTeams()

-- Handle new players
Players.PlayerAdded:Connect(function(player)
	task.wait(0.1)
	if not player.Team then
		-- Assign to smallest team if not at max capacity
		local smallestTeam = TeamService:GetSmallestTeam()
		if not TeamService:IsTeamFull(smallestTeam) then
			TeamService:AddPlayerToTeam(player, smallestTeam)
		end
	end
end)

-- Handle player removal
Players.PlayerRemoving:Connect(function(player)
	TeamService:RemovePlayerFromTeam(player)
end)

return TeamService
