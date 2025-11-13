# Roblox Place Structure for CTF

This document describes how to organize your Roblox place for the CTF system.

## Recommended Explorer Structure

```
Place Name
├── Workspace
│   ├── BlueSpawn (Part)
│   │   └── [Optional: Multiple spawn points inside]
│   ├── RedSpawn (Part)
│   │   └── [Optional: Multiple spawn points inside]
│   ├── BlueFlag (Part or Model)
│   │   └── [Flag model with Team Color or custom design]
│   ├── RedFlag (Part or Model)
│   │   └── [Flag model with Team Color or custom design]
│   ├── BlueCaptureZone (Part)
│   │   └── [Invisible part marking capture area]
│   ├── RedCaptureZone (Part)
│   │   └── [Invisible part marking capture area]
│   ├── Map (Optional: Folder)
│   │   ├── Terrain
│   │   ├── Buildings
│   │   └── Obstacles
│   └── Atmosphere (Optional: For environmental effects)
│
├── ServerScriptService
│   ├── GameInitializer (Script)
│   ├── CTFGameManager (Script)
│   └── MapSetup (Script) [Optional: For custom setup]
│
├── StarterPlayer
│   ├── StarterCharacterScripts
│   │   └── FlagCarrierHandler (LocalScript)
│   └── StarterPlayerScripts
│       └── CTFUIManager (LocalScript)
│
├── ReplicatedStorage
│   ├── Modules (Folder)
│   │   ├── TeamService (ModuleScript)
│   │   ├── FlagService (ModuleScript)
│   │   └── SpawnService (ModuleScript)
│   ├── RemoteEvents (Folder)
│   │   ├── OnFlagPickup (RemoteEvent)
│   │   ├── OnFlagDrop (RemoteEvent)
│   │   ├── OnFlagCapture (RemoteEvent)
│   │   ├── OnScoreUpdate (RemoteEvent)
│   │   ├── OnGameStateChange (RemoteEvent)
│   │   └── OnMatchEnd (RemoteEvent)
│   └── [Optional: Assets folder for models, images, sounds]
│
└── Teams
    ├── Blue (Team)
    └── Red (Team)
```

## Part Details

### Spawn Points

**BlueSpawn:**
- Type: Part or SpawnLocation
- Size: Large enough for players to land safely
- Position: In or near blue team's base
- Properties:
  - CanCollide: true (if Part) or default (if SpawnLocation)
  - TopSurface: Studs
  - Properties: BrickColor = Cyan (optional, for visibility)

**RedSpawn:**
- Same as BlueSpawn but positioned at red team's base
- BrickColor = Red (optional, for visibility)

### Flag Objects

**BlueFlag & RedFlag:**
- Type: Part or Model
- Size: Small enough to grab (1x1x1 or similar)
- Properties:
  - CanCollide: false
  - CanTouch: true
  - Anchored: true (optional, prevents physics)
  - TopSurface: Smooth
  - BrickColor: Cyan (Blue) or Red (Red)
- Position: Floating above ground in each team's base

**Flag Design Tips:**
- Use a distinctive shape (sphere, cube, flag model)
- Add a part above it with text for team identification
- Consider adding a ParticleEmitter or Light for visibility
- Make it visually distinct from other objects

### Capture Zones

**BlueCaptureZone & RedCaptureZone:**
- Type: Part
- Size: Should cover entire team's "base" area
- Properties:
  - CanCollide: false (invisible, non-blocking)
  - Transparency: 0.5-1 (invisible in-game)
  - CanTouch: true
  - TopSurface: Smooth
  - BottomSurface: Smooth
- Position: Covering the team's base/home area
- Color: Useful in Studio (won't show in-game with transparency=1)

**Important:** These are detected by the TouchInterest system. When an opposing team member with the flag touches this zone, flag capture is triggered.

## Size Recommendations

| Element | Width | Height | Depth | Notes |
|---------|-------|--------|-------|-------|
| BlueSpawn | 20-30 | 3-5 | 20-30 | Varies by map |
| RedSpawn | 20-30 | 3-5 | 20-30 | Varies by map |
| BlueFlag | 2 | 2 | 2 | Standard flag size |
| RedFlag | 2 | 2 | 2 | Standard flag size |
| BlueCaptureZone | 40-60 | 20-30 | 40-60 | Covers base area |
| RedCaptureZone | 40-60 | 20-30 | 40-60 | Covers base area |

## Map Layout Example

```
                    Red Base
                    ┌──────────┐
                    │ Red Flag │
                    │ RedSpawn │
                    │  RedCZ   │  <- Capture Zone
                    └──────────┘
                         │
         ┌────────────────┼────────────────┐
         │   Neutral Area - Map Elements  │
         │     (terrain, obstacles)       │
         └────────────────┼────────────────┘
                         │
                    ┌──────────┐
                    │BlueSpawn │
                    │ Blue Flg │
                    │ BlueCZ   │  <- Capture Zone
                    └──────────┘
                    Blue Base
```

## Setup Process in Roblox Studio

### Step 1: Create Spawn Areas

1. Insert a Part into Workspace: `Insert > Part`
2. Name it "BlueSpawn"
3. Scale it to a comfortable platform size (20×3×20)
4. Position it at one end of your map
5. Repeat for "RedSpawn" at the opposite end

### Step 2: Create Flags

1. Insert a Part: `Insert > Part`
2. Name it "BlueFlag"
3. Make it small (2×2×2)
4. Change BrickColor to Cyan
5. Position it above the ground in BlueSpawn area
6. Repeat for "RedFlag" with Red color in RedSpawn area

### Step 3: Create Capture Zones

1. Insert a Part: `Insert > Part`
2. Name it "BlueCaptureZone"
3. Make it large (60×30×60) to cover the base
4. Set Transparency: 0.8 (so you can see through in Studio)
5. Set CanCollide: false (so players can walk through)
6. Set TopSurface and BottomSurface: Smooth
7. Position it to cover your Blue base
8. Repeat for "RedCaptureZone"

### Step 4: Add Scripts

1. In ServerScriptService:
   - Insert a new Script
   - Name it "GameInitializer"
   - Paste content from `src/ServerScriptService/GameInitializer.server.lua`
   - Insert another Script "CTFGameManager"
   - Paste content from `src/ServerScriptService/CTFGameManager.server.lua`

2. In StarterPlayer > StarterPlayerScripts:
   - Insert a LocalScript
   - Name it "CTFUIManager"
   - Paste content from `src/StarterPlayer/StarterPlayerScripts/CTFUIManager.lua`

3. In StarterPlayer > StarterCharacterScripts:
   - Insert a LocalScript
   - Name it "FlagCarrierHandler"
   - Paste content from `src/StarterPlayer/StarterCharacterScripts/FlagCarrierHandler.lua`

### Step 5: Add Modules

1. In ReplicatedStorage, create a Folder: "Modules"
2. For each module file:
   - Right-click Modules folder → Insert Module Script
   - Name it appropriately (TeamService, FlagService, SpawnService)
   - Paste content from corresponding file in `src/ReplicatedStorage/Modules/`

3. In ReplicatedStorage, create a Folder: "RemoteEvents"
4. For each remote event:
   - Right-click RemoteEvents folder → Insert RemoteEvent
   - Name it (OnFlagPickup, OnFlagDrop, etc.)

## Common Configurations

### Small Arena (4v4 max)

- Spawn platforms: 15×3×15
- Flags: 1.5×1.5×1.5
- Capture zones: 30×20×30
- Distance between bases: 60 studs

### Medium Arena (8v8 max)

- Spawn platforms: 25×3×25
- Flags: 2×2×2
- Capture zones: 50×25×50
- Distance between bases: 100 studs

### Large Arena (16v16 max)

- Spawn platforms: 40×3×40
- Flags: 2.5×2.5×2.5
- Capture zones: 80×30×80
- Distance between bases: 150+ studs

## Optional Enhancements

### Add Atmosphere
- Insert an Atmosphere object in Workspace
- Adjust Glare and Haze for ambiance

### Add Ambient Light
- Properties > Lighting > Ambient
- Set to suitable color for your theme

### Add Music
- Create a Part with a Sound object
- Looped music for match ambiance

### Add Safe Zones
- Create non-combat areas
- Use SpawnService:DefineSafeZone() to mark them

### Add Obstacles
- Create various parts for tactical gameplay
- Place between bases for cover

## Testing Your Setup

1. Place 2 test accounts in the game
2. Verify both spawn at correct locations
3. Run to opposite flag and attempt pickup
4. Verify flag attaches to character
5. Return to own base to test capture
6. Verify score updates and match ends

## Troubleshooting

**Players spawning at wrong location:**
- Check SpawnService:RegisterSpawn() names match your parts
- Verify spawn parts have correct Position values

**Flags not picking up:**
- Ensure CanTouch = true on flag parts
- Check part isn't Anchored or has CanCollide blocking contact
- Verify Part name matches FlagService:SetupFlag() call

**Capture not triggering:**
- Check CaptureZone parts have CanTouch = true
- Verify zone size covers intended area
- Confirm flag carrier is opposite team

**Teams not showing:**
- Check Teams service has Blue/Red teams created
- Verify TeamService:InitializeTeams() is called

## File Export/Import

To save your place structure:

1. In Roblox Studio: File > Save to File (.rbxl)
2. Store in repository: `/src/place_name.rbxl`
3. For source control, keep scripts in .lua files separately

To import modules from files:
- Copy-paste from .lua files into Studio scripts
- Or use Roblox Studio's built-in sync features
