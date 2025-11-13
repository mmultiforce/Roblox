# Starter Map Implementation Guide

This guide provides complete step-by-step instructions for building the Starter Map from scratch in Roblox Studio, based on the design specifications in this repository.

## Table of Contents
1. [Getting Started](#getting-started)
2. [Part 1: Basic Setup](#part-1-basic-setup)
3. [Part 2: Build Team Bases](#part-2-build-team-bases)
4. [Part 3: Create Midfield](#part-3-create-midfield)
5. [Part 4: Add Obstacles](#part-4-add-obstacles)
6. [Part 5: Configure Lighting & Audio](#part-5-configure-lighting--audio)
7. [Part 6: Add Scripts](#part-6-add-scripts)
8. [Part 7: Testing & Polish](#part-7-testing--polish)
9. [Part 8: Export](#part-8-export)

## Getting Started

### Tools You Need
- Roblox Studio (free from https://www.roblox.com/create)
- This repository with the map documentation and scripts
- A text editor (for viewing/copying scripts)

### Time Required
- Basic implementation: 2-3 hours
- Full polish: 3-4 hours
- Testing and iteration: 1-2 hours

### Estimated Final Result
- Complete, playable map
- Two themed bases with spawn points
- Midfield with tactical obstacles
- Safe zones and damage prevention
- Lighting and ambient audio
- Ready to export as .rbxlx file

## Part 1: Basic Setup

### Step 1.1: Create New Place
1. Open Roblox Studio
2. Select **Create New**
3. Choose **Baseplate** template (includes basic terrain)
4. Click **Create**

**What you get:**
- Empty workspace with a baseplate
- Default lighting
- Ready for editing

### Step 1.2: Configure Workspace Limits
1. In the **Properties** panel on the right, find the **Workspace**
2. Set these properties:
   - **Gravity**: 196.2 (default)
   - **FallenPartsDestroyHeight**: -50 (keeps fallen parts from piling up)

### Step 1.3: Prepare for Building
1. Keep the **Explorer** window visible (View → Explorer)
2. Keep the **Properties** window visible (View → Properties)
3. Use **View → Output** to watch for errors

## Part 2: Build Team Bases

### Step 2.1: Create Base Platform (Team 1)

**Team 1 Base Position**: (-80, 5, 0) [Blue team, left side]

1. In Explorer, right-click **Workspace** → **Insert Object** → **Part**
2. Name it: `Team1_Base`
3. In Properties, set:
   - **Position**: X = -80, Y = 5, Z = 0
   - **Size**: X = 40, Y = 2, Z = 40
   - **Color**: Blue (search for color picker in Properties)
   - **Material**: Concrete
   - **CanCollide**: true
   - **Anchored**: true

4. Create a second part for the top platform (where flag will go):
   - Name: `Team1_Flag`
   - **Position**: X = -80, Y = 15, Z = 0
   - **Size**: X = 8, Y = 1, Z = 8
   - **Color**: Blue
   - **Material**: Metal
   - **Anchored**: true

### Step 2.2: Create Base Platform (Team 2)

**Team 2 Base Position**: (80, 5, 0) [Red team, right side]

1. Right-click **Workspace** → **Insert Object** → **Part**
2. Name it: `Team2_Base`
3. In Properties, set:
   - **Position**: X = 80, Y = 5, Z = 0
   - **Size**: X = 40, Y = 2, Z = 40
   - **Color**: Red
   - **Material**: Concrete
   - **Anchored**: true

4. Create flag platform:
   - Name: `Team2_Flag`
   - **Position**: X = 80, Y = 15, Z = 0
   - **Size**: X = 8, Y = 1, Z = 8
   - **Color**: Red
   - **Material**: Metal
   - **Anchored**: true

### Step 2.3: Create Spawn Points (Team 1)

Create 5 spawn location parts for Team 1. These should be semi-circle around the base:

**Spawn Point Positions** (relative to Team 1 base at -80, 5, 0):

1. **Spawn A (Main)**: Position (-80, 7, -5)
2. **Spawn B (Left)**: Position (-85, 7, -10)
3. **Spawn C (Right)**: Position (-75, 7, -10)
4. **Spawn D (Backup Left)**: Position (-90, 7, 0)
5. **Spawn E (Backup Right)**: Position (-70, 7, 0)

For each spawn point:
1. Right-click **Workspace** → **Insert Object** → **SpawnLocation**
2. Name: `Team1_Spawn_A` (through E)
3. Set Properties:
   - **Position**: [As listed above]
   - **Size**: X = 5, Y = 3, Z = 5
   - **Color**: Blue
   - **Material**: Neon
   - **CanCollide**: true
   - **Anchored**: true
   - **CanCollide**: true
   - **Duration**: 0 (instant respawn)

### Step 2.4: Create Spawn Points (Team 2)

**Spawn Point Positions** (mirrored from Team 1, relative to Team 2 base at 80, 5, 0):

1. **Spawn A (Main)**: Position (80, 7, 5)
2. **Spawn B (Left)**: Position (85, 7, 10)
3. **Spawn C (Right)**: Position (75, 7, 10)
4. **Spawn D (Backup Left)**: Position (90, 7, 0)
5. **Spawn E (Backup Right)**: Position (70, 7, 0)

For each spawn point:
1. Right-click **Workspace** → **Insert Object** → **SpawnLocation**
2. Name: `Team2_Spawn_A` (through E)
3. Set Properties:
   - **Position**: [As listed above]
   - **Size**: X = 5, Y = 3, Z = 5
   - **Color**: Red
   - **Material**: Neon
   - **CanCollide**: true
   - **Anchored**: true
   - **Duration**: 0

### Step 2.5: Create Safe Zones (Team 1)

Safe zones are semi-transparent volume parts that don't collide but trigger scripts.

1. Right-click **Workspace** → **Insert Object** → **Part**
2. Name: `Team1_SafeZone`
3. In Properties, set:
   - **Position**: X = -80, Y = 12, Z = 0
   - **Size**: X = 40, Y = 20, Z = 40
   - **Color**: Light blue
   - **Transparency**: 0.5
   - **CanCollide**: false
   - **Anchored**: true
   - **TopSurface**: Smooth
   - **BottomSurface**: Smooth

### Step 2.6: Create Safe Zone (Team 2)

1. Right-click **Workspace** → **Insert Object** → **Part**
2. Name: `Team2_SafeZone`
3. In Properties, set:
   - **Position**: X = 80, Y = 12, Z = 0
   - **Size**: X = 40, Y = 20, Z = 40
   - **Color**: Light red
   - **Transparency**: 0.5
   - **CanCollide**: false
   - **Anchored**: true

## Part 3: Create Midfield

### Step 3.1: Create Ground Plane

The midfield is the open area between the two bases where most combat happens.

1. Right-click **Workspace** → **Insert Object** → **Part**
2. Name: `Midfield_Ground`
3. In Properties, set:
   - **Position**: X = 0, Y = 4, Z = 0
   - **Size**: X = 160, Y = 1, Z = 160
   - **Color**: Green (or appropriate terrain color)
   - **Material**: Grass
   - **Anchored**: true
   - **CanCollide**: true

### Step 3.2: Create Connection Routes

Create pathways from bases to midfield:

**Team 1 to Midfield (3 routes)**:
1. Right-click **Workspace** → **Insert Object** → **Part**
2. Name: `Midfield_Route_1A`
3. Set:
   - **Position**: X = -50, Y = 4.5, Z = 0
   - **Size**: X = 60, Y = 1, Z = 10
   - **Color**: Green
   - **Anchored**: true

4. Name: `Midfield_Route_1B` (left flank)
5. Set:
   - **Position**: X = -70, Y = 4.5, Z = 30
   - **Size**: X = 20, Y = 1, Z = 20
   - **Anchored**: true

6. Name: `Midfield_Route_1C` (right flank)
7. Set:
   - **Position**: X = -70, Y = 4.5, Z = -30
   - **Size**: X = 20, Y = 1, Z = 20
   - **Anchored**: true

**Team 2 to Midfield** (mirrored):
- Repeat above but mirror positions (positive X values instead of negative)

## Part 4: Add Obstacles

### Step 4.1: Create Obstacle Walls

Obstacles provide tactical cover and encourage varied engagement.

**Wall A** (left side):
1. Right-click **Workspace** → **Insert Object** → **Part**
2. Name: `Obstacle_WallA`
3. Set:
   - **Position**: X = -30, Y = 5, Z = -20
   - **Size**: X = 15, Y = 10, Z = 3
   - **Color**: Dark Gray
   - **Material**: Metal
   - **Anchored**: true
   - **CanCollide**: true

**Wall B** (right side, mirrored):
1. Name: `Obstacle_WallB`
2. Set:
   - **Position**: X = 30, Y = 5, Z = 20
   - **Size**: X = 15, Y = 10, Z = 3
   - **Anchored**: true

**Wall C** (left flank):
1. Name: `Obstacle_WallC`
2. Set:
   - **Position**: X = -15, Y = 5, Z = 40
   - **Size**: X = 12, Y = 8, Z = 3
   - **Anchored**: true

**Wall D** (right flank, mirrored):
1. Name: `Obstacle_WallD`
2. Set:
   - **Position**: X = 15, Y = 5, Z = -40
   - **Size**: X = 12, Y = 8, Z = 3
   - **Anchored**: true

**Wall E** (optional center):
1. Name: `Obstacle_WallE`
2. Set:
   - **Position**: X = 0, Y = 5, Z = 0
   - **Size**: X = 10, Y = 6, Z = 3
   - **Anchored**: true

### Step 4.2: Add Optional Ramps

Ramps add vertical variety to the map. Optional but recommended:

1. Right-click **Workspace** → **Insert Object** → **Part**
2. Name: `Ramp_Team1`
3. Set:
   - **Position**: X = -60, Y = 6, Z = -30
   - **Size**: X = 20, Y = 1, Z = 10
   - **Rotation**: X = 30 (to create 30-degree angle)
   - **Anchored**: true

4. Create mirrored ramp for Team 2

## Part 5: Configure Lighting & Audio

### Step 5.1: Configure Lighting

1. In Explorer, click on **Lighting** (if not visible, right-click Workspace)
2. In Properties, set:
   - **Ambient**: (0.5, 0.5, 0.5) - RGB values
   - **Brightness**: 2
   - **ClockTime**: 14 (2:00 PM - optimal angle)

### Step 5.2: Add Atmosphere (Optional but recommended)

1. Click on **Atmosphere** in Explorer (or right-click Lighting → Insert Object → Atmosphere)
2. Set:
   - **Density**: 0.3
   - **Offset**: 0
   - **Color**: (0.78, 0.78, 0.78) - Light gray

### Step 5.3: Add Ambient Audio

1. In Explorer, right-click **SoundService** → **Insert Object** → **Sound**
2. Name: `BackgroundMusic`
3. In Properties, set:
   - **SoundId**: `rbxassetid://6348394325` (example ambient music ID)
   - **Volume**: 0.3
   - **Looped**: true
   - **PlayOnRemove**: false

4. In **SoundService**, make sure the Sound object is selected
5. Press the **Play** button in Studio toolbar to test audio

**Note:** You can find other Roblox asset sound IDs by browsing the Roblox catalog or using known IDs.

## Part 6: Add Scripts

### Step 6.1: Add DamageController Script

This script manages damage prevention in safe zones.

1. In Explorer, click on **ServerScriptService**
2. Right-click → **Insert Object** → **Script**
3. Name it: `DamageController`
4. Double-click to open the script editor
5. Delete all default code
6. Copy and paste the code from `/scripts/DamageController.lua`
7. Press Ctrl+S to save
8. Close the script editor

### Step 6.2: Add SafeZoneVolume Scripts

These scripts trigger when players enter/leave safe zones.

1. In Explorer, click on `Team1_SafeZone` part
2. Right-click → **Insert Object** → **Script**
3. Name: `SafeZoneScript`
4. Double-click to open
5. Copy and paste code from `/scripts/SafeZoneVolume.lua`
6. Save (Ctrl+S)

7. Repeat for `Team2_SafeZone`:
   - Click `Team2_SafeZone`
   - Right-click → Insert Script
   - Name: `SafeZoneScript`
   - Paste SafeZoneVolume.lua code
   - Save

## Part 7: Testing & Polish

### Step 7.1: Basic Functional Test

1. Press **F5** or click **Run** to test the map
2. Check:
   - Do you spawn at a spawn location?
   - Can you move around?
   - Can you reach the midfield?
   - Can you see the other base?
   - Do obstacles block movement appropriately?

3. Press **Stop** to exit test

### Step 7.2: Navigation Test

1. Run again (F5)
2. Test these paths:
   - From Team 1 base → Center → Team 2 base
   - From Team 1 base → Left flank → Center
   - From Team 1 base → Right flank → Center
3. Ensure all paths are passable and comfortable

### Step 7.3: Safe Zone Test

1. Run (F5)
2. Enter safe zone (blue area around Team 1 base)
3. Check Output console (View → Output)
4. Look for messages about entering/leaving safe zone

### Step 7.4: Visual Polish

1. Check lighting (is it too dark? too bright?)
2. Check colors (are Team 1 and Team 2 clearly distinguished?)
3. Verify obstacles are positioned well
4. Ensure no parts are floating awkwardly

### Step 7.5: Generate Navigation Mesh

For advanced features (dashing, double jumping):

1. In Studio, go to **View → Navigation Mesh**
2. Studio automatically generates mesh for terrain navigation
3. Look for green highlighted areas showing navigation paths
4. Verify mesh connects all bases and midfield

## Part 8: Export

### Step 8.1: Save in Studio

1. Press **Ctrl+S** or **File → Save**
2. In the dialog, name it: `StarterMap_v1`
3. Choose format: **RBXLX** (XML Format)
4. Save to location: `/home/engine/project/maps/`

### Step 8.2: Verify Export

1. Check that file was created:
   ```bash
   ls -lh /home/engine/project/maps/StarterMap_v1.rbxlx
   ```
   Should show a file around 2-3 MB

### Step 8.3: Test the Export

1. Open Roblox Studio fresh
2. **File → Open**
3. Navigate to and open the exported file
4. Verify map loads correctly
5. Run test (F5) to verify functionality

## Optimization Tips

### Performance
- Keep part count under 1,000 (combine similar parts if possible)
- Use terrain instead of many individual parts for ground
- Optimize textures (use appropriate resolution)
- Test FPS regularly

### Navigation
- Ensure minimum 3-stud wide pathways
- Avoid narrow corridors that trap players
- Test with R6 avatar (tallest standard avatar)
- Verify spawn points are accessible

### Balance
- Keep symmetry - mirror changes across center
- Measure distances (spawn to flag, base to base)
- Test with multiple players
- Gather feedback

## Common Issues & Solutions

### Problem: Parts are floating or misaligned
**Solution**: Check Position and Size properties. Ensure Y position accounts for Part height.

### Problem: Can't reach certain areas
**Solution**: Look for narrow passages. Widen paths to 4+ studs. Test with R6 avatar.

### Problem: Map too small/large
**Solution**: Adjust part sizes. Verify base separation is 160 studs. Check midfield size is 160×160.

### Problem: Scripts not working
**Solution**: Check Output console for errors. Verify script is in correct parent (ServerScriptService or Part). Ensure script syntax is correct.

### Problem: Lighting looks wrong
**Solution**: Adjust Ambient and Brightness in Lighting properties. Try different ClockTime values (6-18).

## Next Steps After Implementation

1. **Create documentation**: Take screenshots of your map
2. **Test thoroughly**: Use testing checklist from MAP_DESIGN.md
3. **Gather feedback**: Have others playtest and comment
4. **Create variants**: Design alternative versions
5. **Submit to voting**: Follow EXPORT_GUIDE.md for community voting

## Resources

- **Design specs**: `/docs/MAP_DESIGN.md`
- **Export guide**: `/docs/EXPORT_GUIDE.md`
- **Scripts reference**: `/scripts/`
- **Roblox docs**: https://developer.roblox.com/
- **Roblox Studio**: https://www.roblox.com/create

## Support

If you get stuck:
1. Check the MAP_DESIGN.md for specifications
2. Review this guide's relevant section
3. Check Roblox Studio Help (Help menu)
4. Look at the generated map for reference layout

---

**Estimated Timeline:**
- Part 1-2 (Setup & Bases): 20-30 minutes
- Part 3-4 (Midfield & Obstacles): 20-30 minutes
- Part 5-6 (Lighting, Audio, Scripts): 15-20 minutes
- Part 7 (Testing & Polish): 15-30 minutes
- Part 8 (Export): 5-10 minutes
- **Total**: 1.5-2.5 hours for functional map

Good luck! 🎮
