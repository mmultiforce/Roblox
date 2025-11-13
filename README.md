# Roblox CTF (Capture the Flag)

A complete Capture the Flag game system for Roblox built with modular server-side scripts and client-side UI synchronization.

## Features

- **Team System**: Automatic blue/red team balancing with 8-player caps per team
- **Flag Mechanics**: Players steal enemy flags, carry them to base for scoring
- **Win Condition**: First team to capture 5 flags wins the match
- **Auto-Reset**: Flags automatically reset when dropped by carrier
- **Spawn Protection**: 3-second invulnerability period after respawning
- **Client Sync**: Real-time UI updates with RemoteEvents
- **Touch Detection**: Flags attach to carrier characters when picked up
- **Match State Broadcasting**: All players receive live score and game state updates

## Project Structure

```
src/
├── ServerScriptService/
│   ├── GameInitializer.server.lua      # Sets up game on startup
│   └── CTFGameManager.server.lua       # Core game logic & scoring
├── ReplicatedStorage/
│   ├── Modules/
│   │   ├── TeamService.lua             # Team management & balancing
│   │   ├── FlagService.lua             # Flag mechanics
│   │   └── SpawnService.lua            # Spawn & safe-zone handling
│   └── RemoteEvents/
│       ├── OnFlagPickup.lua            # Flag pickup event
│       ├── OnFlagDrop.lua              # Flag drop event
│       ├── OnFlagCapture.lua           # Flag capture event
│       ├── OnScoreUpdate.lua           # Score sync event
│       ├── OnGameStateChange.lua       # Game state sync event
│       └── OnMatchEnd.lua              # Match end event
└── StarterPlayer/
    ├── StarterPlayerScripts/
    │   └── CTFUIManager.lua            # Client UI & event listeners
    └── StarterCharacterScripts/
        └── FlagCarrierHandler.lua      # Character-level flag handling
```

## Module Documentation

### TeamService
Manages player team assignments with automatic balancing.

**Key Methods:**
- `InitializeTeams()` - Creates Blue/Red teams
- `BalanceTeams()` - Redistributes players evenly
- `AddPlayerToTeam(player, teamName)` - Assigns player to team
- `GetPlayerTeam(player)` - Returns player's current team name
- `IsTeamFull(teamName)` - Checks if team at 8-player capacity
- `GetSmallestTeam()` - Returns team with fewer players

**Configuration:**
```lua
MAX_TEAM_SIZE = 8              -- Max players per team
TEAM_NAMES = { "Blue", "Red" } -- Team identifiers
```

### GameManager
Core CTF logic: match initialization, flag events, scoring, win conditions.

**Key Methods:**
- `InitializeMatch()` - Starts new match with team balancing
- `EndMatch()` - Determines winner and broadcasts result
- `OnFlagPickup(player, flagTeam)` - Called when player touches flag
- `OnFlagDrop(flagTeam)` - Called when carrier dies/leaves
- `OnFlagCapture(player, flagTeam)` - Called when flag reaches enemy base
- `IsMatchActive()` - Checks if match in progress
- `GetGameState()` - Returns current match state

**Configuration:**
```lua
MAX_TEAM_SIZE = 8
WINS_NEEDED = 5                -- First to 5 captures wins
FLAG_RESET_DELAY = 5           -- Seconds before auto-reset
SPAWN_SAFETY_DURATION = 3      -- Invulnerability time
```

### FlagService
Handles flag behavior: pickup, drop, attachment to characters.

**Key Methods:**
- `SetupFlag(flag, teamName, basePosition)` - Initializes flag for gameplay
- `PickupFlag(flag, player, teamName)` - Called when touched
- `DropFlag(teamName)` - Removes carrier and resets flag
- `ResetFlag(teamName)` - Returns flag to base position
- `IsFlagCarried(teamName)` - Checks if flag currently carried
- `GetFlagCarrier(teamName)` - Returns carrier's UserId

**Configuration:**
```lua
FLAG_CARRY_REGION_SIZE = 5     -- Flag attachment range
TOUCH_DEBOUNCE = 0.5           -- Debounce for repeated touches
FLAG_RESET_DELAY = 5           -- Auto-reset delay
```

### SpawnService
Manages spawn locations and spawn protection zones.

**Key Methods:**
- `RegisterSpawn(spawnPart, teamName)` - Register team spawn point
- `GetSpawnLocation(teamName)` - Get random spawn for team
- `SpawnPlayer(player)` - Teleport player to team spawn
- `GrantSpawnProtection(player)` - Give 3-second invulnerability
- `HasSpawnProtection(player)` - Check if protected
- `DefineSafeZone(regionPart)` - Create non-combat zone

**Configuration:**
```lua
SPAWN_SAFETY_DURATION = 3      -- Protection duration
SPAWN_REGION_RADIUS = 20       -- Safe zone detection radius
```

## RemoteEvents

All events are stored in `ReplicatedStorage.RemoteEvents` and automatically created by `GameInitializer.server.lua`.

| Event | Fired From | Arguments | Purpose |
|-------|-----------|-----------|---------|
| `OnFlagPickup` | Server | `(playerUserId, teamName)` | Flag picked up |
| `OnFlagDrop` | Server | `(teamName)` | Flag dropped/reset |
| `OnFlagCapture` | Server | `(playerUserId, flagTeam, captureTeam, blueScore, redScore)` | Flag captured |
| `OnScoreUpdate` | Server | `(blueScore, redScore)` | Score changed |
| `OnGameStateChange` | Server | `(gameState)` | Match state updated |
| `OnMatchEnd` | Server | `(winnerTeam, winningScore)` | Match ended |

## Setup Instructions

### 1. Create Place Structure in Roblox Studio

1. Create a new Place in Roblox Studio
2. In the Explorer, right-click `ServerScriptService` and insert the scripts from `/src/ServerScriptService/`
3. In the Explorer, create the following structure:
   - `ReplicatedStorage > Modules` (folder)
   - `ReplicatedStorage > RemoteEvents` (folder)
   - Copy Lua files from `/src/ReplicatedStorage/` to their corresponding locations

### 2. Add Player Scripts

1. In the Explorer, right-click `StarterPlayer > StarterPlayerScripts` → Insert `LocalScript`
2. Copy content from `src/StarterPlayer/StarterPlayerScripts/CTFUIManager.lua`
3. Right-click `StarterPlayer > StarterCharacterScripts` → Insert `LocalScript`
4. Copy content from `src/StarterPlayer/StarterCharacterScripts/FlagCarrierHandler.lua`

### 3. Set Up Map Elements

Create the following in Workspace:

**Team Spawns:**
- Create two areas (e.g., platforms or regions) for Blue and Red teams
- Name them or place SpawnLocations inside them
- These will be detected by SpawnService

**Flags:**
- Create two flag models (parts or models) to represent each team's flag
- Place one in Blue base, one in Red base
- Note their positions for FlagService setup

**Bases:**
- Create defined capture zones at each team's base
- Use TouchInterests to detect when flag carrier enters

### 4. Initialize in Game

The game auto-initializes on startup via `GameInitializer.server.lua`:
- Creates Blue/Red teams if they don't exist
- Creates all RemoteEvents in ReplicatedStorage
- Loads and initializes TeamService
- Starts match after 2-second delay

## Configuration

### Adjusting Game Parameters

Edit constants in the modules:

**CTFGameManager.server.lua:**
```lua
WINS_NEEDED = 5                -- Change to win at different score
FLAG_RESET_DELAY = 5           -- Adjust flag reset timing
MAX_TEAM_SIZE = 8              -- Modify team capacity
```

**TeamService.lua:**
```lua
MAX_TEAM_SIZE = 8              -- Team size limit
```

**FlagService.lua:**
```lua
TOUCH_DEBOUNCE = 0.5           -- Min time between flag touches
```

### Safe Zones

Create non-combat regions using SpawnService:

```lua
local SpawnService = require(game.ReplicatedStorage.Modules.SpawnService)
local isInSafeZone = SpawnService:DefineSafeZone(safezonePartModel)
if isInSafeZone(player.Character.HumanoidRootPart.Position) then
    -- Prevent combat/flag capture
end
```

## Testing in Studio

### Manual Testing Steps

1. **Team Balancing:**
   - Join with multiple accounts
   - Verify even split between Blue/Red teams
   - Confirm max 8 per team

2. **Flag Pickup:**
   - Stand on enemy flag
   - Verify flag attaches to character
   - Check UI shows flag status

3. **Flag Capture:**
   - Carry flag to enemy base
   - Verify capture triggers score update
   - Check flag resets to base

4. **Match Win:**
   - Force score to 4-4
   - Carry one more flag
   - Verify match ends and winner announced

5. **Spawn Protection:**
   - Join and spawn
   - Try attacking within 3 seconds
   - Verify invulnerability

6. **Flag Reset:**
   - Pick up flag and die
   - Wait 5 seconds
   - Verify flag returns to base

## API Reference

### Example: Starting a Match

```lua
local GameManager = require(game.ServerScriptService.CTFGameManager)
GameManager:InitializeMatch()
```

### Example: Checking Game State

```lua
local GameManager = require(game.ServerScriptService.CTFGameManager)
local state = GameManager:GetGameState()
print("Blue Score:", state.blueScore)
print("Red Score:", state.redScore)
print("Match Active:", state.isActive)
```

### Example: Adding Flag Carrier Effects

In `FlagCarrierHandler.lua`, add visual effects:

```lua
local function onFlagPickupEvent(playerId, teamName)
    if playerId == player.UserId then
        carryingFlag = teamName
        -- Add glow effect
        character:FindFirstChild("Humanoid"):FindFirstChild("Head").PointLight = Instance.new("PointLight")
        -- Play sound, etc.
    end
end
```

## Common Issues

**Flags Not Detecting:**
- Ensure flags have CanCollide=false and CanTouch=true
- Check touch detection with humanoid in character

**Teams Not Balancing:**
- Verify TeamService module is in ReplicatedStorage.Modules
- Check for errors in GameInitializer startup

**UI Not Showing:**
- Confirm CTFUIManager in StarterPlayer.StarterPlayerScripts
- Check RemoteEvents are created in ReplicatedStorage

**Score Not Updating:**
- Verify flag is actually carried by checking carrier UserId
- Confirm OnFlagCapture fired correctly

## Performance Notes

- Script uses efficient touch detection with debouncing
- Remote events fire only on state changes (not every frame)
- Team balancing runs once at match start
- Spawn protection automatically removed after duration

## License

This CTF system is designed for Roblox game development. Customize and extend as needed for your game.
