# Starter Map Design Document

## Overview
The Starter Map is a symmetrical, team-based map designed for capture-the-flag and team gameplay modes in Roblox. The map emphasizes balance, accessibility, and tactical depth with clear sightlines and varied cover options.

## Design Principles

### 1. Symmetry
- **Perfect Mirror Layout**: Both bases are identically positioned relative to center
- **Equal Resources**: Both teams have identical spawn points, safe zones, and pathways
- **Balanced Map Control**: No team has inherent advantage in map geography

### 2. Accessibility
- **R6 Optimization**: Minimum 3-stud wide pathways for comfortable avatar movement
- **Clear Navigation**: Obvious routes between bases and midfield
- **Beginner Friendly**: Intuitive layout that doesn't confuse new players

### 3. Tactical Depth
- **Multiple Routes**: Multiple ways to approach enemy base
- **Cover System**: Varied terrain and obstacles provide strategic positioning
- **Skill Ceiling**: Advanced players can use momentum and positioning for advantage

### 4. Pacing
- **Compact Size**: Fast engagement times (spawn to combat in ~10 seconds)
- **Active Midfield**: Constant sightlines encourage aggressive play
- **Safe Respawning**: Protected base areas allow regrouping

## Map Sections

### Team 1 Base (Blue) - Position: (-80, 5, 0)
**Dimensions**: 40×40 studs

**Components**:
- **Platform**: 40×40×2 studs base platform
- **Safe Zone**: 40×40×20 studs volume, centered on platform
- **Flag Pedestal**: 3×3×8 studs pole + 8×8×1 platform
- **Spawn Points**: 5 locations in semicircle, 10 studs from flag
- **Visual Theme**: Blue accent colors, metallic theme
- **Connection Points**: 3 exits to midfield (main route + 2 flanks)

### Midfield Area - Position: (0, 0, 0)
**Dimensions**: 160×160 studs

**Layout**:
```
┌─────────────────────────────────────────┐
│          TEAM 1 FLAG                    │
│                                         │
│  ┌────────────┐                         │
│  │  Obstacle  │      Open Sightline     │
│  │ Wall A     │                         │
│  └────────────┘                         │
│                                         │
│     ┌──────────────────────────────┐    │
│     │   CENTER OPEN AREA           │    │
│     │   Direct Line Between Flags  │    │
│     └──────────────────────────────┘    │
│                                         │
│  ┌────────────┐                         │
│  │  Obstacle  │                         │
│  │ Wall B     │                         │
│  └────────────┘                         │
│                                         │
│          TEAM 2 FLAG                    │
└─────────────────────────────────────────┘
```

**Obstacles** (4-6 walls):
- **Wall A**: 15×3×10 studs at (-30, 5, -20)
- **Wall B**: 15×3×10 studs at (30, 5, 20)
- **Wall C**: 12×3×8 studs at (-15, 5, 40) (flank protection)
- **Wall D**: 12×3×8 studs at (15, 5, -40) (flank protection)
- **Wall E** (optional): 10×3×6 studs at (0, 5, 0) (center height variation)

**Sightlines**:
- Direct line: Base to base through center
- Flanking routes: Around side obstacles
- Elevated view: Flag pedestals overlooking midfield

### Team 2 Base (Red) - Position: (80, 5, 0)
**Dimensions**: 40×40 studs

**Components** (mirrored from Team 1):
- **Platform**: 40×40×2 studs base platform
- **Safe Zone**: 40×40×20 studs volume, centered on platform
- **Flag Pedestal**: 3×3×8 studs pole + 8×8×1 platform
- **Spawn Points**: 5 locations in semicircle, 10 studs from flag
- **Visual Theme**: Red accent colors, metallic theme
- **Connection Points**: 3 exits to midfield (main route + 2 flanks)

## Technical Specifications

### Map Bounds
- **Total Area**: 320×320 studs (sufficient for team gameplay)
- **Playable Area**: 280×280 studs (excluding outer boundaries)
- **Height**: Ground at Y=0, max terrain at Y=30

### Physics Configuration
- **Gravity**: Standard Roblox gravity (196.2 studs/s²)
- **Friction**: Normal (materials: Concrete/Metal)
- **Elasticity**: Low (prevents excessive bouncing)

### Lighting Configuration
```
Ambient: Color3.fromRGB(128, 128, 128) [0.5, 0.5, 0.5]
Brightness: 2
ClockTime: 14 (2:00 PM, optimal lighting angle)
Atmosphere: Enabled
  - Density: 0.3
  - Offset: 0
  - Color: Color3.fromRGB(200, 200, 200)
  - Decay: Color3.fromRGB(50, 50, 50)
```

### Audio Configuration
- **Background Music**: 
  - Type: Ambient/Electronic
  - Duration: 60-120 seconds (looped)
  - Volume: 0.3 (doesn't interfere with gameplay audio)
  - Asset ID: [To be filled with actual audio ID]
- **Ambient Sound Effects** (optional):
  - Wind ambience: 0.2 volume
  - Mechanical hum: 0.15 volume

### Navigation Mesh
- **Generation**: Generated using Roblox Studio's built-in NavigationMesh
- **Agent Size**: 3.5 studs (for R6 avatars with weapons)
- **Coverage**: All bases, all midfield areas, all obvious pathways
- **Support**:
  - Walking: All areas with NavigationMesh
  - Dashing: Open corridors (minimum 5 studs wide)
  - Double Jumping: Available in center open areas

## Spawn Point Layout

### Team 1 Spawn Locations (relative to base center at -80, 5, 0)
1. **Spawn A (Main)**: (-80, 7, -5)
2. **Spawn B (Left)**: (-85, 7, -10)
3. **Spawn C (Right)**: (-75, 7, -10)
4. **Spawn D (Backup Left)**: (-90, 7, 0)
5. **Spawn E (Backup Right)**: (-70, 7, 0)

### Team 2 Spawn Locations (mirrored at 80, 5, 0)
1. **Spawn A (Main)**: (80, 7, 5)
2. **Spawn B (Left)**: (85, 7, 10)
3. **Spawn C (Right)**: (75, 7, 10)
4. **Spawn D (Backup Left)**: (90, 7, 0)
5. **Spawn E (Backup Right)**: (70, 7, 0)

## Minimap Reference Points

All reference points are marked with part names in Workspace:

```
Workspace
├── Map (Group)
│   ├── Team1Base
│   │   ├── Flag (Position: -80, 15, 0)
│   │   └── SafeZone
│   ├── Team2Base
│   │   ├── Flag (Position: 80, 15, 0)
│   │   └── SafeZone
│   ├── Midfield
│   │   ├── CenterPoint (Position: 0, 5, 0)
│   │   └── Obstacles
│   │       ├── WallA
│   │       ├── WallB
│   │       ├── WallC
│   │       └── WallD
```

## Balance Metrics

### Symmetry Verification Checklist
- [ ] Base dimensions identical (40×40 studs)
- [ ] Flag heights identical (15 studs)
- [ ] Safe zone dimensions identical (40×40×20)
- [ ] Spawn point distances from flag identical
- [ ] Distance to nearest obstacle identical from both bases
- [ ] Midfield obstacle placement symmetrical around center
- [ ] Visual assets mirrored appropriately

### Gameplay Balance Checklist
- [ ] Spawn to midfield engagement time: 8-12 seconds
- [ ] Flag capture time (fastest route): 10-15 seconds
- [ ] Escape route from flag: Clear path >3 studs wide
- [ ] Cover density: 30-40% of midfield area
- [ ] Open sightlines: Minimum one clear line from base to base
- [ ] Movement options: Minimum 2 routes to enemy base
- [ ] High ground advantage: Minimal (flags only slightly elevated)

## Environmental Details

### Material Palette
- **Platforms**: Concrete (gray)
- **Obstacles**: Metal (darker gray with slight sheen)
- **Accents** (Team 1): Blue glow/paint effects
- **Accents** (Team 2): Red glow/paint effects
- **Ground**: Grass (for natural feel in outdoor theme)

### Prop Placement
- **Team 1 Base Props**: 
  - Flag markers (blue pennant shapes)
  - Decorative crates/barriers
  - Team-specific signage
- **Team 2 Base Props**:
  - Flag markers (red pennant shapes)
  - Decorative crates/barriers
  - Team-specific signage
- **Midfield Props**:
  - Neutral environmental details (rocks, pipes, etc.)
  - Visual direction markers
  - Optional: Neutral banner/signage

## Performance Targets

- **FPS on Baseline Device**: 60+ FPS
- **Player Count**: 10v10 (20 total) with stable 50+ FPS
- **Total Part Count**: <1,000 (optimized)
- **Total Face Count**: <5,000
- **Texture Memory**: <50 MB
- **Script Memory Overhead**: <10 MB

## Future Iteration Notes

When creating map variants:
- **Maintain Symmetry**: Always mirror changes across center
- **Preserve Navigation**: Don't create dead ends or impossible barriers
- **Test Movement**: Verify R6 avatars can navigate all changes
- **Document Changes**: Note what's different from base map
- **Gather Feedback**: Include feedback section in variant documentation

## File Export Checklist

Before exporting map files:
- [ ] All scripts saved and functional
- [ ] Lighting configured and saved
- [ ] Audio files assigned to Sound objects
- [ ] Navigation mesh generated and verified
- [ ] All props positioned correctly
- [ ] Spawn points tested and accessible
- [ ] Safe zones functional
- [ ] No errors in Output console
- [ ] Map saved (Ctrl+S)
- [ ] Export as .rbxlx format for version control

## References and Resources

- Roblox Studio Documentation: https://developer.roblox.com/
- Map Design Theory: https://www.roblox.com/docs/
- Performance Guidelines: https://developer.roblox.com/docs/performance
