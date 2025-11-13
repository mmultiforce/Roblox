# CTF System Architecture

## Overview

The Roblox CTF system is built with a modular architecture separating concerns into specialized services and modules. Communication between server and client occurs via RemoteEvents for real-time synchronization.

## System Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                      Client Layer                            │
├─────────────────────────────────────────────────────────────┤
│  CTFUIManager (StarterPlayerScripts)                         │
│  └─ Displays score, team, flag status, match state          │
│  FlagCarrierHandler (StarterCharacterScripts)               │
│  └─ Handles character-level flag detection & cleanup        │
└─────────────────────────────────────────────────────────────┘
                          ▲ │
        ┌────────RemoteEvents (One-way from Server)────────┐
        │                    ▼ │
┌─────────────────────────────────────────────────────────────┐
│                      Server Layer                            │
├─────────────────────────────────────────────────────────────┤
│  GameInitializer                                             │
│  └─ Startup initialization, creates RemoteEvents            │
│                                                              │
│  CTFGameManager (Game Logic Hub)                             │
│  ├─ Match state & scoring                                   │
│  ├─ Flag event handling                                     │
│  ├─ Win condition checking                                  │
│  └─ Event broadcasting to clients                           │
│                                                              │
│  Services (Modules)                                         │
│  ├─ TeamService: Team management & balancing               │
│  ├─ FlagService: Flag mechanics                             │
│  └─ SpawnService: Spawn locations & protection              │
│                                                              │
│  MapSetup (Custom Configuration)                            │
│  └─ Map-specific initialization                             │
└─────────────────────────────────────────────────────────────┘
        ▲                                  ▼
        │                  ┌───────────────────────────┐
        └──────────────────│ Roblox Engine             │
                           │ (Services, Physics, etc)  │
                           └───────────────────────────┘
```

## Data Flow

### Flag Pickup Flow

```
Player touches flag part
  │
  ├─→ FlagService.OnFlagTouched()
  │    ├─ Verify flag not carried
  │    ├─ Verify different team
  │    └─ Call GameManager.OnFlagPickup()
  │
  └─→ GameManager.OnFlagPickup()
      ├─ Update game state
      │  └─ gameState.blueFlagCarrier = playerId
      ├─ Fire OnFlagPickup event
      │  └─ All clients receive notification
      └─ Log action
```

### Flag Capture Flow

```
Flag carrier enters capture zone
  │
  ├─→ Capture zone touched detection
  │    └─ Call GameManager.OnFlagCapture()
  │
  └─→ GameManager.OnFlagCapture()
      ├─ Verify carrier has flag
      ├─ Verify opposite team
      ├─ Increment score
      │  └─ gameState.blueScore += 1
      ├─ Call OnFlagDrop()
      │  └─ Reset flag to base
      ├─ Fire OnFlagCapture event
      │  └─ All clients receive new score
      ├─ Check win condition
      │  └─ If score >= 5, end match
      └─ Fire OnScoreUpdate event
         └─ Update UI on clients
```

### Team Balancing Flow

```
GameManager.InitializeMatch()
  │
  └─→ TeamService.BalanceTeams()
      ├─ Clear all team assignments
      ├─ Shuffle player list randomly
      ├─ Distribute evenly
      │  ├─ Odd players → Team A
      │  └─ Even players → Team B
      └─ Fire OnGameStateChange
         └─ Broadcast new game state
```

## Module Responsibilities

### GameManager (CTFGameManager.server.lua)

**Responsibilities:**
- Match initialization and state management
- Flag event coordination
- Score tracking and win condition checking
- Broadcasting game state to clients
- Player removal handling

**Key State:**
```lua
gameState = {
    isActive: boolean,
    blueScore: number,
    redScore: number,
    blueFlagCaptured: boolean,
    redFlagCaptured: boolean,
    blueFlagCarrier: UserId or nil,
    redFlagCarrier: UserId or nil,
}
```

### TeamService (ReplicatedStorage/Modules/TeamService.lua)

**Responsibilities:**
- Team creation and initialization
- Player team assignment
- Team balancing
- Team capacity enforcement

**Key Methods:**
- `InitializeTeams()` - Create teams
- `BalanceTeams()` - Distribute players evenly
- `AddPlayerToTeam(player, team)` - Assign player
- `GetPlayerTeam(player)` - Get team name
- `IsTeamFull(team)` - Check capacity

**Data Tracked:**
```lua
playerTeams = {
    [UserId]: "TeamName",
    ...
}
```

### FlagService (ReplicatedStorage/Modules/FlagService.lua)

**Responsibilities:**
- Flag setup and initialization
- Touch detection and pickup logic
- Flag attachment to characters
- Flag state tracking

**Key State Per Flag:**
```lua
flagStates[teamName] = {
    flag: Part,
    teamName: string,
    basePosition: Vector3,
    isCarried: boolean,
    carrier: UserId or nil,
    lastPickupTime: number,
}
```

### SpawnService (ReplicatedStorage/Modules/SpawnService.lua)

**Responsibilities:**
- Spawn location registration
- Player spawning at correct locations
- Spawn protection management
- Safe zone definition

**Key Methods:**
- `RegisterSpawn(part, team)` - Register spawn point
- `SpawnPlayer(player)` - Teleport to spawn
- `GrantSpawnProtection(player)` - Give invulnerability
- `HasSpawnProtection(player)` - Check protection status

## Event Communication

### RemoteEvent Architecture

All RemoteEvents follow a one-way server-to-client pattern:

```
Server → RemoteEvent → All Connected Clients
```

**OnFlagPickup**
- Arguments: `(playerUserId: number, flagTeam: string)`
- Fired when: Player picks up flag
- Recipients: All clients
- UI Update: Flag status indicator

**OnFlagDrop**
- Arguments: `(flagTeam: string)`
- Fired when: Flag dropped (carrier died/left)
- Recipients: All clients
- UI Update: Flag returns to base
- Auto-reset after CONFIG.FLAG_RESET_DELAY

**OnFlagCapture**
- Arguments: `(playerUserId: number, flagTeam: string, captureTeam: string, blueScore: number, redScore: number)`
- Fired when: Flag successfully captured
- Recipients: All clients
- UI Update: Score updated, flag reset
- Action: May trigger match end

**OnScoreUpdate**
- Arguments: `(blueScore: number, redScore: number)`
- Fired when: Any score change
- Recipients: All clients
- UI Update: Score display

**OnGameStateChange**
- Arguments: `(gameState: table)`
- Fired when: Match state changes (start, flag pickup, etc)
- Recipients: All clients
- UI Update: General state refresh

**OnMatchEnd**
- Arguments: `(winnerTeam: string, winningScore: number)`
- Fired when: Match concludes (team reaches 5 captures)
- Recipients: All clients
- UI Update: Winner announcement

## Configuration Hierarchy

```
CONFIG (in each module)
│
├─ TeamService
│  ├─ MAX_TEAM_SIZE: 8
│  ├─ TEAM_NAMES: {"Blue", "Red"}
│  └─ TEAM_COLORS: {Blue: RGB, Red: RGB}
│
├─ GameManager
│  ├─ MAX_TEAM_SIZE: 8
│  ├─ WINS_NEEDED: 5
│  ├─ FLAG_RESET_DELAY: 5
│  └─ SPAWN_SAFETY_DURATION: 3
│
├─ FlagService
│  ├─ FLAG_CARRY_REGION_SIZE: 5
│  ├─ TOUCH_DEBOUNCE: 0.5
│  └─ FLAG_RESET_DELAY: 5
│
└─ SpawnService
   ├─ SPAWN_SAFETY_DURATION: 3
   └─ SPAWN_REGION_RADIUS: 20
```

## State Persistence

### What's Tracked Per Match

1. **Score** - Persistent across flag resets, reset on match end
2. **Team Assignment** - Persistent until player leaves or re-balance
3. **Flag Carrier** - Cleared when flag dropped or capture triggered
4. **Spawn Protection** - Duration-limited (3 seconds), auto-removed
5. **Match State** - Active/Inactive, reset on match end

### What's NOT Persistent

- Individual flag positions (resets to base on drop)
- Touch debounce timers (resets after duration)
- Spawn protection status (expires after duration)

## Integration Points

### Map Integration

Maps must provide:
1. **Spawn locations** - Parts named or containing spawn points
2. **Flag objects** - Parts for Blue/Red flags
3. **Capture zones** - Parts marking capture areas
4. **Optional safe zones** - Parts defining non-combat areas

### Script Integration

To add custom logic:
1. Extend FlagService for custom flag behavior
2. Create custom RemoteEvent listeners in UIManager
3. Add hooks to PlayerAdded/Removed events
4. Extend GameManager for custom win conditions

## Performance Characteristics

### Event Firing Frequency

| Event | Frequency | Trigger |
|-------|-----------|---------|
| OnFlagPickup | ~1/minute | Player touches flag |
| OnFlagDrop | ~1/minute | Carrier dies/leaves |
| OnFlagCapture | ~1/match | Goal reached |
| OnScoreUpdate | ~1/match | Score incremented |
| OnGameStateChange | ~1/match | Major state change |
| OnMatchEnd | 1/match | Match concludes |

### Memory Usage

- Per player: ~200 bytes (team assignment, spawn protection)
- Per flag: ~400 bytes (state tracking, touch detection)
- Per match: ~1 KB (game state, score tracking)
- **Total for 16 players:** ~4 KB

### Latency

| Operation | Expected Latency |
|-----------|------------------|
| Flag pickup detection | <100ms |
| Capture detection | <100ms |
| Score update on client | <200ms |
| UI refresh | <50ms |
| Remote event broadcast | <50ms |

## Error Handling

### Graceful Degradation

1. **Missing Module** - GameInitializer creates RemoteEvents on-demand
2. **Missing RemoteEvent** - Scripts create if not found
3. **Player Disconnect** - OnPlayerRemoving clears flag carrier
4. **Script Error** - Try-catch for non-critical paths

### Validation

1. **Team Verification** - Check player team exists before operations
2. **Flag State** - Verify carrier before operations
3. **Capture Validation** - Multiple checks before incrementing score
4. **Match State** - Only allow actions when match is active

## Testing Approach

### Unit Testing
- Each module tested independently
- Verify methods return correct values
- Check state updates

### Integration Testing
- Test module interactions
- Verify events fire correctly
- Check client-server sync

### System Testing
- Full match from start to win
- Multiple simultaneous captures
- Client disconnection handling
- Rapid flag changes

## Future Extensibility

### Planned Features (Not Implemented)

- **Flag timeout** - Flag automatically resets if not captured in X seconds
- **Power-ups** - Temporary boosts for flag carriers
- **Assist tracking** - Award points for assists
- **Replay system** - Record and playback matches
- **Ranking system** - Track player statistics
- **Map rotation** - Multiple maps with voting
- **Spectator mode** - Watch without playing
- **Tutorials** - In-game learning system

### Extension Points

1. **Custom flag logic** - Override FlagService methods
2. **Custom team logic** - Extend TeamService
3. **Custom spawning** - Use SpawnService hooks
4. **Custom UI** - Extend CTFUIManager
5. **Custom sounds** - Add to event handlers

## Deployment Checklist

- [ ] All scripts in correct locations
- [ ] Teams created in Teams service
- [ ] RemoteEvents created in ReplicatedStorage
- [ ] Modules loaded successfully
- [ ] Map elements positioned
- [ ] Flag parts configured
- [ ] Capture zones created
- [ ] Spawn points registered
- [ ] Game starts without errors
- [ ] Players spawn correctly
- [ ] Flags pickupable
- [ ] Captures trigger scoring
- [ ] UI displays correctly
- [ ] Events broadcast properly
