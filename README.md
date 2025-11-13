# Roblox Starter Map

A compact symmetrical map designed for tactical gameplay with two themed bases, safe zones, and optimized navigation for R6 avatars.

## Map Features

### Layout
- **Symmetrical Design**: Mirror image bases on opposite sides
- **Compact Size**: Optimized for fast-paced gameplay (typically 200x200 studs playable area)
- **Themed Bases**: Two distinct themed spawning locations with team-specific visual identity
- **Midfield Area**: Clear sightlines with balanced accessibility

### Core Elements

#### 1. Team Bases
- **Team 1 Base** (Blue): Left side with themed architecture
- **Team 2 Base** (Red): Right side with mirrored layout
- Safe zone volumes that prevent damage
- Flag pedestals for capture-the-flag gameplay
- Spawn points (3-5 per team)

#### 2. Safe Zones
- **Properties**:
  - Damage disabled within zone
  - Visual indicators (gradient terrain or particle effects)
  - Approximately 30-40 studs radius
  - Respawn points inside

#### 3. Obstacles & Tactical Elements
- Mid-level walls (8-10 studs high) for cover
- Varied terrain with ramps and platforms
- Multiple sightlines for diverse engagement ranges
- Low obstacles in center for skill-based combat

#### 4. Navigation Support
- **R6 Avatar Optimization**: Wide pathways (3+ studs minimum)
- **Dashing Support**: Smooth, obstacle-free corridors for movement abilities
- **Double Jump Support**: Open vertical spaces where possible
- Navigation mesh configuration in Roblox Studio

#### 5. Environmental Polish
- **Lighting**: Directional light (sun) with ambient light
- **Audio**: Background ambient music (low volume)
- **Props**: Team-specific decorations and environmental elements
- **Minimap Points**: Named regions for navigation reference

## Map Dimensions & Layout

```
┌─────────────────────────────────────────────┐
│        TEAM 1 BASE (BLUE)    │  FLAG 1      │
│     Safe Zone                │  Pedestal    │
│  Spawn Points (5)            │              │
│                              │              │
│  ┌──────────────────────────────────────┐   │
│  │                                      │   │
│  │         MIDFIELD AREA                │   │
│  │    (Open Sightlines)                 │   │
│  │    Obstacles for Cover               │   │
│  │                                      │   │
│  └──────────────────────────────────────┘   │
│                              │              │
│     Safe Zone                │  FLAG 2      │
│  Spawn Points (5)            │  Pedestal    │
│        TEAM 2 BASE (RED)     │              │
└─────────────────────────────────────────────┘
```

## How to Create/Edit the Map

### Prerequisites
- Roblox Studio (Download from [roblox.com](https://www.roblox.com/create))
- Basic understanding of Roblox Studio workspace

### Steps to Create the Map

#### 1. Create New Place
- Open Roblox Studio
- Create a new "Baseplate" or blank place
- Select View → Output to see console

#### 2. Build Team Bases
- **Base Structure**: 
  - Create a Part (20×20×2 studs) for base platform
  - Position: Team 1 at (-80, 5, 0), Team 2 at (80, 5, 0)
  - Apply Team1/Team2 colors (Blue/Red)

- **Safe Zone Volume**:
  - Insert a Part (40×40×20 studs)
  - Set Transparency: 0.5, CanCollide: false
  - Position centered on base platform
  - Add script (see `scripts/SafeZoneVolume.lua`)

- **Spawn Points** (create 5 per team):
  - Insert SpawnLocation parts (5×5×3 studs each)
  - Set CanCollide: true
  - Parent to Team1 or Team2 folder
  - Position in semicircle around base center

- **Flag Pedestal**:
  - Create a pole (3×3×8 studs) in center of base
  - Top platform (8×8×1 studs) for flag placement
  - Position: Team 1 at (-80, 15, 0), Team 2 at (80, 15, 0)

#### 3. Create Midfield Area
- **Ground Plane**: 160×160×1 studs, positioned at Y=4, centered at (0,0)
- **Center Line**: Optional visual (thin line or different material)

#### 4. Add Obstacles
- **Cover Walls** (height: 8-10 studs):
  - Place 4-6 strategically around midfield
  - Avoid perfectly linear walls for tactical depth
  - Suggested positions: diagonals, near flag pedestals

- **Ramps** (optional, for movement variety):
  - Angle: 30-45 degrees
  - Width: 4-6 studs minimum

#### 5. Lighting Setup
```lua
-- In Lighting service:
Ambient: (0.5, 0.5, 0.5) [RGB]
Brightness: 2
ClockTime: 14 (2 PM)

-- Directional Light (Sun):
-- Create Part as sun, position high above map
-- Or use Roblox Studio's built-in lighting
```

#### 6. Audio Setup
```lua
-- Background Music:
-- Insert Sound in SoundService or Workspace
-- SoundId: rbxassetid://[MUSIC_ID]
-- Volume: 0.3
-- Looped: true
```

#### 7. Minimap Reference Points
Create part structure for minimap:
```
Workspace
├── Map
│   ├── Team1Base (Position: -80, 5, 0)
│   ├── Team2Base (Position: 80, 5, 0)
│   ├── Flag1 (Position: -80, 15, 0)
│   ├── Flag2 (Position: 80, 15, 0)
│   ├── Midfield (Position: 0, 0, 0)
│   └── Obstacles
│       ├── Wall1
│       ├── Wall2
│       └── ... (additional walls)
```

#### 8. Navigation Mesh
- Open Settings (View → Settings in Studio)
- Enable "NavigationMesh" visualization
- Paths should connect all bases and midfield
- Ensure 3+ stud corridors for R6 avatars
- Test with dummy R6 character

## Scripts

### SafeZoneVolume.lua
Place this script in safe zone parts to prevent damage:

```lua
-- SafeZoneVolume
local zone = script.Parent

local function onTouched(hit)
    local character = hit.Parent
    local humanoid = character:FindFirstChild("Humanoid")
    
    if humanoid then
        -- Apply safe zone effect
        if not character:GetAttribute("InSafeZone") then
            character:SetAttribute("InSafeZone", true)
        end
    end
end

local function onTouchEnded(hit)
    local character = hit.Parent
    local humanoid = character:FindFirstChild("Humanoid")
    
    if humanoid then
        character:SetAttribute("InSafeZone", false)
    end
end

zone.Touched:Connect(onTouched)
zone.TouchEnded:Connect(onTouchEnded)
```

### DamageController.lua
Place in ServerScriptService to manage damage and safe zones:

```lua
-- DamageController
local Players = game:GetService("Players")

local function preventDamageInSafeZone(humanoid, character)
    local originalTakeDamage = humanoid.TakeDamage
    
    function humanoid:TakeDamage(damage)
        if not character:GetAttribute("InSafeZone") then
            originalTakeDamage(humanoid, damage)
        end
    end
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        local humanoid = character:WaitForChild("Humanoid")
        preventDamageInSafeZone(humanoid, character)
        
        character:SetAttribute("InSafeZone", false)
    end)
end)
```

## Exporting the Map

### Export as .rbxl (Binary Format)
1. In Roblox Studio: **File → Save As**
2. Choose location: `/maps/StarterMap.rbxl`
3. Ensure "Save as Studio Place" is selected
4. Click Save

### Export as .rbxlx (XML Format - Better for Version Control)
1. In Roblox Studio: **File → Save As**
2. Choose location: `/maps/StarterMap.rbxlx`
3. Format: RBXLX (XML)
4. Click Save

### Recommended: Use Version Control
- Store .rbxlx in `/maps/` directory
- Both text and binary diffs work reasonably well
- For collaboration: consider using Rojo (GitHub: rojo-rbx/rojo)

## Iterating on Map Variants

### Creating Variants
1. **Save Base Version**: Export current map as `StarterMap_v1.rbxlx`
2. **Create Variant**: File → Save As → `StarterMap_Variant_[Name].rbxlx`
3. **Modify**:
   - Change obstacle placement
   - Adjust safe zone sizes
   - Modify lighting or theme
   - Add/remove spawn points

### Variant Examples
- **CompactMode**: Smaller map (160×160 studs)
- **OpenSightlines**: Minimal obstacles, skill-based
- **CQCMode**: Close Quarters, many obstacles
- **SeasonalTheme**: Holiday/seasonal reskins

### Community Voting Process
1. **Repository Structure**:
   ```
   maps/
   ├── StarterMap_v1.rbxlx (Base)
   ├── variants/
   │   ├── StarterMap_CompactMode.rbxlx
   │   ├── StarterMap_OpenSightlines.rbxlx
   │   └── StarterMap_CQCMode.rbxlx
   └── exports/
       └── (screenshots/thumbnails)
   ```

2. **Documentation for Each Variant**:
   ```
   Variant: CompactMode
   - Size: 160×160 studs
   - Playstyle: Fast-paced, skill-focused
   - Changes: Fewer obstacles, tighter spacing
   - Recommended for: Competitive play
   ```

3. **GitHub Integration**:
   - Create branch for each variant: `map-variant-compactmode`
   - Pull Request with:
     - Screenshots/thumbnail
     - Gameplay description
     - Balance notes
     - Community feedback section
   - Users vote via reactions or comments

4. **Selection Criteria**:
   - Gameplay balance (spawn-to-flag distance symmetry)
   - Navigation mesh validation
   - R6 avatar movement comfort
   - Visual appeal and theme consistency

## Testing Checklist

- [ ] Map loads without errors
- [ ] Both teams spawn correctly
- [ ] Safe zones prevent damage (test with fire trap)
- [ ] Flags are accessible and capture-able
- [ ] Clear sightlines from bases to midfield
- [ ] Navigation mesh covers all playable areas
- [ ] R6 avatars can navigate comfortably (no getting stuck)
- [ ] Dashing ability works across open areas
- [ ] Double jumping available in open spaces
- [ ] Lighting is appropriate (not too dark/bright)
- [ ] Audio plays without audio errors
- [ ] Minimap shows reference points correctly
- [ ] Performance: Stable FPS on target devices
- [ ] No physics glitches or collision issues

## File Structure

```
/home/engine/project/
├── README.md (this file)
├── .gitignore
├── maps/
│   ├── StarterMap_v1.rbxlx
│   └── variants/
│       └── (future variants)
├── docs/
│   ├── MAP_DESIGN.md
│   └── EXPORT_GUIDE.md
├── scripts/
│   ├── SafeZoneVolume.lua
│   └── DamageController.lua
└── exports/
    └── (screenshots/thumbnails)
```

## Next Steps

1. Follow the "How to Create/Edit the Map" section
2. Export the completed map to `/maps/StarterMap_v1.rbxlx`
3. Run testing checklist
4. Document your variant approach
5. Set up voting/selection process for community
6. Create PR with map and documentation

## Resources

- [Roblox Studio Documentation](https://developer.roblox.com/)
- [Roblox Lua API Reference](https://developer.roblox.com/en-us/api-reference)
- [Rojo - Roblox Development Tools](https://github.com/rojo-rbx/rojo)
- [Roblox Community Forums](https://devforum.roblox.com/)

## License

This map and associated scripts are part of the Roblox project repository.
