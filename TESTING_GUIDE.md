# CTF System Testing Guide

This guide provides comprehensive testing procedures for the Capture the Flag system in Roblox Studio.

## Pre-Test Setup

### 1. Studio Configuration

1. Open your CTF place in Roblox Studio
2. Enable **Output** window: View > Output
3. Enable **Command Bar** for console testing
4. Set Players to 2+ for testing (Test > Run with Multiple Players)

### 2. Initial Checklist

- [ ] All scripts are in correct locations
- [ ] Teams exist in game.Teams (Blue and Red)
- [ ] ReplicatedStorage has Modules and RemoteEvents folders
- [ ] Flag parts exist in Workspace (BlueFlag, RedFlag)
- [ ] Capture zones exist in Workspace
- [ ] Spawn areas properly positioned

## Unit Tests

### Test 1: Team Service - Team Creation

**Objective:** Verify teams are initialized correctly

**Steps:**
1. Launch with 1 player
2. Open Command Bar (or check Output)
3. Type: `print(game:GetService("Teams"):GetChildren())`
4. Verify output shows "Blue" and "Red" teams

**Expected Result:**
```
Blue
Red
```

**Success Criteria:**
- Both teams exist
- Team colors are correct (Blue=Blue, Red=Red)

---

### Test 2: Team Service - Player Assignment

**Objective:** Verify players are assigned to teams correctly

**Steps:**
1. Launch with 2 players
2. Check Output for assignment messages
3. Inspect each player's Team property

**Expected Output:**
```
[TeamService] Added Player1 to Blue team
[TeamService] Added Player2 to Red team
```

**Success Criteria:**
- Each player assigned to a team
- Teams are balanced (equal or differ by 1)

---

### Test 3: Team Service - Team Capacity

**Objective:** Verify team size limits are enforced

**Steps:**
1. Launch with 18 players
2. Monitor team assignments in Output
3. Count players per team

**Expected Behavior:**
- First 8 go to Blue
- Next 8 go to Red
- 17th and 18th wait or go to Blue (balanced)

**Success Criteria:**
- No team exceeds 8 players
- Teams remain balanced

---

### Test 4: Game Manager - Match Initialization

**Objective:** Verify match starts correctly

**Steps:**
1. Launch game (2+ players)
2. Wait 3 seconds
3. Check Output for initialization messages

**Expected Output:**
```
[TeamService] Created team: Blue
[TeamService] Created team: Red
[TeamService] Teams balanced: Blue=1 | Red=1
[CTFGameManager] Match initialized
```

**Success Criteria:**
- Match is active after startup
- Teams are balanced
- Game state is broadcasted

---

### Test 5: Flag Service - Flag Setup

**Objective:** Verify flags are properly initialized

**Steps:**
1. Create a test script in ServerScriptService:
```lua
local FlagService = require(game.ReplicatedStorage.Modules.FlagService)
FlagService:SetupFlag(workspace.BlueFlag, "Blue", workspace.BlueFlag.Position)
FlagService:SetupFlag(workspace.RedFlag, "Red", workspace.RedFlag.Position)
print("Flags setup complete")
```
2. Check Output for confirmation

**Success Criteria:**
- No errors in Output
- Flag properties set correctly
- Touch detection enabled

---

## Integration Tests

### Test 6: Flag Pickup Mechanic

**Objective:** Verify flag pickup works correctly

**Prerequisites:**
- 2 players (different teams)
- Flags positioned above ground

**Steps:**
1. With Player1 (Blue team): Walk to Red flag
2. Stand on flag or touch it
3. Check Output and flag parent

**Expected Output:**
```
[FlagService] Player1 picked up Red flag
[CTFGameManager] Player1 picked up Red flag
```

**Expected Behavior:**
- Flag follows player's character
- Flag attached to player's arm/hand
- UI shows flag status

**Success Criteria:**
- Flag parent changes to player
- Weld created between flag and character
- Flag carrier tracked in game state

---

### Test 7: Flag Drop Mechanic

**Objective:** Verify flag drops when carrier dies

**Prerequisites:**
- Player1 carrying flag from Test 6

**Steps:**
1. With Player1 (flag carrier): Take damage until health depletes
2. Monitor Output and flag position
3. Wait 5 seconds

**Expected Output:**
```
[CTFGameManager] Red flag dropped
[FlagService] Red flag dropped
[CTFGameManager] Red flag reset to base
```

**Expected Behavior:**
- Flag returns to base position
- Flag no longer follows player
- Flag reset after 5 seconds

**Success Criteria:**
- Flag repositioned to base
- Drop event fired correctly
- Auto-reset occurs

---

### Test 8: Flag Capture Mechanic

**Objective:** Verify capture detection and scoring

**Prerequisites:**
- Capture zones properly set up
- Match initialized

**Steps:**
1. Player1 (Blue) picks up Red flag
2. Player1 runs to Red capture zone
3. When Player1 enters Red capture zone, check score

**Expected Output:**
```
[CTFGameManager] Player1 (Blue) captured Red flag!
[CTFGameManager] Score - Blue: 1 | Red: 0
```

**Expected Behavior:**
- Score updates to 1-0
- Red flag resets to base
- Event fires to all clients
- UI updates with new score

**Success Criteria:**
- Score incremented correctly
- Flag reset immediately
- Event broadcasted

---

### Test 9: Win Condition

**Objective:** Verify match ends at 5 captures

**Prerequisites:**
- Players capable of scoring multiple captures

**Steps:**
1. Force Red team to score 4 captures
2. Execute 5th capture
3. Monitor for match end

**How to Force Score (if needed):**
```lua
local GM = require(game.ServerScriptService.CTFGameManager)
print(GM:GetGameState())
```

**Expected Output:**
```
[CTFGameManager] Match ended. Winner: Blue with 5 captures
```

**Expected Behavior:**
- Match stops accepting captures
- Winner announced in UI
- OnMatchEnd event fires
- UI shows winner screen

**Success Criteria:**
- Match ends exactly at 5 captures
- Winner determined correctly
- Event fires to all clients

---

### Test 10: Spawn Protection

**Objective:** Verify invulnerability at spawn

**Prerequisites:**
- 2 players at opposite spawns

**Steps:**
1. Player1 spawns at Blue base
2. Immediately attack Player1 with Player2
3. Verify Player1 takes no damage for 3 seconds
4. Wait 3+ seconds
5. Attack again, damage should register

**Expected Behavior:**
- Hits do no damage for 3 seconds
- After 3 seconds, damage resumes
- UI could show "Protected" indicator

**Success Criteria:**
- Invulnerability active at spawn
- Expires after 3 seconds
- Collision restored

---

## UI Tests

### Test 11: Score Display

**Objective:** Verify UI updates score correctly

**Steps:**
1. Play through multiple captures
2. Observe UI in center-top area
3. Check score updates in real-time

**Expected Behavior:**
- Score displays as "Blue : Red" format
- Updates immediately after capture
- Large, visible font

**Success Criteria:**
- Score always accurate
- Updates are immediate
- UI doesn't obscure gameplay

---

### Test 12: Team Display

**Objective:** Verify team assignment shown to player

**Steps:**
1. Join as any player
2. Look at top-left UI area

**Expected Display:**
```
Team: Blue
```
or
```
Team: Red
```

**Success Criteria:**
- Shows correct team
- Matches player's actual team assignment

---

### Test 13: Flag Status Display

**Objective:** Verify flag status shown correctly

**Steps:**
1. Observe top-right UI
2. Pick up flag
3. Observe UI change

**Expected Display (At start):**
```
Blue Flag: BASE
Red Flag: BASE
```

**Expected Display (While flag carried):**
```
Blue Flag: CARRIED
Red Flag: BASE
```

**Success Criteria:**
- Accurate flag status
- Updates in real-time
- Clear "BASE" vs "CARRIED" indication

---

### Test 14: Match Status Indicator

**Objective:** Verify match status display

**Steps:**
1. Load game
2. Observe bottom-center UI

**Expected Display:**
```
MATCH ACTIVE
```

**Success Criteria:**
- Shows green "MATCH ACTIVE" while playing
- Shows yellow "MATCH WAITING" before start

---

## Performance Tests

### Test 15: Event Broadcasting Performance

**Objective:** Verify RemoteEvents fire efficiently

**Steps:**
1. Add console monitoring
2. Play through multiple captures
3. Monitor Output frequency

**Expected Behavior:**
- Events fire on state change, not every frame
- No spam in Output
- Smooth client updates

**Success Criteria:**
- Events fire ~1-2 times per action
- No frame rate drops
- Clients stay synchronized

---

### Test 16: Memory Efficiency

**Objective:** Verify no memory leaks

**Steps:**
1. Play for extended period (10+ minutes)
2. Monitor game performance
3. Repeat captures multiple times

**Expected Behavior:**
- Consistent frame rate
- No memory growth
- Smooth gameplay throughout

**Success Criteria:**
- Frame rate stable
- No performance degradation
- Players can play indefinitely

---

## Edge Cases

### Test 17: Carrier Disconnect

**Objective:** Verify flag resets if carrier leaves

**Prerequisites:**
- Player1 carrying flag

**Steps:**
1. Player1 is carrying flag
2. Player1 disconnects/leaves game
3. Monitor Output and flag position

**Expected Output:**
```
[CTFGameManager] Red flag dropped
[CTFGameManager] Red flag reset to base
```

**Success Criteria:**
- Flag reset to base when carrier disconnects
- No stuck flags
- Match continues normally

---

### Test 18: Rapid Captures

**Objective:** Verify system handles rapid scoring

**Prerequisites:**
- Two players alternating flag captures

**Steps:**
1. Player1 scores
2. Immediately, Player2 scores
3. Continue alternating rapidly
4. Check score accuracy

**Expected Behavior:**
- Each capture counted
- No duplicate counts
- Score remains accurate

**Success Criteria:**
- All captures recorded
- No score glitches
- System handles rapid input

---

### Test 19: Both Teams at Spawn

**Objective:** Verify spawning doesn't conflict

**Prerequisites:**
- Both teams respawn simultaneously

**Steps:**
1. Force both teams to respawn at same time
2. Monitor spawn positions

**Expected Behavior:**
- Players spawn at correct team bases
- No overlapping spawns
- No collision issues

**Success Criteria:**
- Each team at correct spawn
- No conflicts
- Proper team identification

---

### Test 20: Flag Position Synchronization

**Objective:** Verify all clients see same flag position

**Prerequisites:**
- 2 players, flag being carried

**Steps:**
1. Player1 carries flag
2. Observe flag position on Player2's screen
3. Move around with flag
4. Check if positions match

**Expected Behavior:**
- Flag visible to both players
- Position synchronized
- Movement smooth

**Success Criteria:**
- Flag position matches across clients
- No desynchronization
- No visual glitches

---

## Regression Tests

### Before Each Release

1. **Run all 20 tests above**
2. **Check Output for errors**
3. **Verify no console warnings**
4. **Test with 16 players (max capacity)**
5. **Play full match from start to finish**
6. **Verify no crashes**

### Performance Benchmarks

- Average frame rate: 60+ FPS
- Event fire rate: <5ms per event
- Flag pickup delay: <100ms
- Score update latency: <200ms
- UI update latency: <150ms

---

## Test Report Template

```
Test Date: ___________
Tester: ___________
Build Version: ___________

Tests Passed: _____ / 20
Tests Failed: _____ / 20
Tests Skipped: _____ / 20

Failed Tests:
- Test #__: _______________
- Test #__: _______________

Issues Found:
1. [Description of issue]
2. [Description of issue]

Performance Notes:
- Frame Rate: ______ FPS
- Memory Usage: ______ MB
- Issues: _______________

Sign-off:
Tester: ___________________
Date: _____________________
```

---

## Debugging Tips

### Enable Debug Output

Add to CTFGameManager.server.lua:
```lua
local DEBUG = true

if DEBUG then
    print("[CTF] State:", GameManager:GetGameState())
end
```

### Monitor RemoteEvents

In Command Bar:
```lua
local events = game.ReplicatedStorage.RemoteEvents:GetChildren()
for _, event in pairs(events) do
    print(event.Name)
end
```

### Check Team Assignments

In Command Bar:
```lua
for _, player in pairs(game.Players:GetPlayers()) do
    print(player.Name, "->", player.Team.Name)
end
```

### Verify Game State

In Command Bar:
```lua
local GM = require(game.ServerScriptService.CTFGameManager)
print(GM:GetGameState())
```

---

## Automation Ideas

### Automated Capture Test

```lua
-- Simulate repeated captures for stress testing
local GM = require(game.ServerScriptService.CTFGameManager)
for i = 1, 10 do
    task.wait(0.5)
    print("Capture", i)
end
```

### Monitor Event Firing

```lua
local events = game.ReplicatedStorage.RemoteEvents:GetChildren()
for _, event in pairs(events) do
    if event:IsA("RemoteEvent") then
        print("Listening to", event.Name)
    end
end
```

---

## Success Criteria Checklist

- [ ] All 20 tests pass
- [ ] No errors in Output
- [ ] Frame rate remains 60+ FPS
- [ ] No memory leaks
- [ ] All features work as expected
- [ ] UI displays correctly
- [ ] Events fire reliably
- [ ] Clients stay synchronized
- [ ] Game playable for extended time
- [ ] Edge cases handled gracefully
