# Quick Start Guide - Roblox Starter Map Project

Get up and running with the Starter Map in 15 minutes!

## Prerequisites

- Roblox Studio installed (free download from https://www.roblox.com/create)
- Basic familiarity with Roblox Studio interface
- This repository cloned to your computer

## 5-Minute Quick Start

### Step 1: Open the Map
1. Open Roblox Studio
2. Click **File → Open**
3. Navigate to: `maps/StarterMap_v1.rbxlx`
4. Click **Open**

Wait for the map to fully load (status bar at bottom will show progress).

### Step 2: Test the Map
1. Press **F5** or click the **Run** button
2. You'll spawn at one of the team spawn points
3. Move around to explore the map:
   - Use **WASD** to move
   - Use **Space** to jump
   - Use mouse to look around
4. Press **Stop** (or Esc) to exit test mode

### Step 3: Exit Test Mode
- Press **Stop** button or close the test window

**Congratulations!** You've just loaded and tested the Starter Map! 🎉

## What's in the Map?

After loading, explore these features:

### Team Bases
- **Left side (Blue)**: Team 1 spawn area
- **Right side (Red)**: Team 2 spawn area
- Each has a flag pedestal in the center

### Midfield
- Open area in the center with obstacles
- Walls provide cover and tactical positioning
- Multiple routes between bases

### Safe Zones
- Semi-transparent volumes around each base
- When you enter, the area name appears
- Prevents damage (if DamageController script is active)

## Understanding the Project Structure

```
/home/engine/project/
├── README.md                    ← Main documentation (YOU ARE HERE)
├── QUICK_START.md              ← This file
├── maps/
│   ├── StarterMap_v1.rbxlx     ← THE MAP FILE (load this in Studio)
│   ├── README.md               ← Map file documentation
│   └── variants/               ← Custom map variants (future)
├── docs/
│   ├── MAP_DESIGN.md          ← Detailed design specs
│   ├── EXPORT_GUIDE.md        ← How to export and create variants
│   └── VARIANT_TEMPLATE.md    ← Template for new variants
├── scripts/
│   ├── SafeZoneVolume.lua     ← Safe zone damage prevention
│   └── DamageController.lua   ← Game damage logic
└── exports/
    └── screenshots/           ← Map screenshots/thumbnails
```

## Next Steps

### To Test the Map More Thoroughly
1. Load the map in Studio
2. Check the **Testing Checklist** in `docs/MAP_DESIGN.md`
3. Follow each item to verify functionality

### To Understand the Design
Read `docs/MAP_DESIGN.md` for:
- Detailed specifications (map size, positions, etc.)
- Component descriptions (bases, safe zones, obstacles)
- Balance metrics and design principles

### To Create a Variant
Follow `docs/EXPORT_GUIDE.md` for:
- How to modify the map
- How to save as a new variant
- How to take screenshots
- How to submit for community voting

### To Understand the Scripts
Check `scripts/` directory for:
- `SafeZoneVolume.lua` - How safe zones work
- `DamageController.lua` - How damage is managed

## Common Tasks

### I want to see what the map looks like visually
**Option 1 - Quick preview:**
- Look for screenshots in `exports/screenshots/` directory

**Option 2 - In Roblox Studio:**
1. Load `maps/StarterMap_v1.rbxlx`
2. Use View → Isometric to get overhead view
3. Press Ctrl+Shift+P to take a screenshot

### I want to modify the map
1. Load `maps/StarterMap_v1.rbxlx` in Roblox Studio
2. Make your changes (add/remove obstacles, change colors, etc.)
3. Press Ctrl+S to save
4. Test with F5
5. Repeat until satisfied

**Important:** If you're creating a variant, save as a NEW file, not over the original!

### I want to create a map variant
1. Read `docs/EXPORT_GUIDE.md` → "Creating a Map Variant"
2. Load base map: `maps/StarterMap_v1.rbxlx`
3. Make modifications
4. Save as: `maps/variants/StarterMap_[YourName].rbxlx`
5. Take screenshots
6. Create documentation in `docs/variants/`

### I want to understand the game design
Read these in order:
1. This file (QUICK_START.md) - Overview
2. `docs/MAP_DESIGN.md` - Detailed specifications
3. `README.md` - Features and layout

### I want to contribute improvements
1. Create a branch: `git checkout -b feature/my-improvement`
2. Make your changes
3. Test thoroughly
4. Create a pull request describing your improvements

## Important Notes for Editing

### When Editing in Roblox Studio

**Save Frequently!**
- Press **Ctrl+S** often
- Create backups before major changes

**Test Regularly!**
- Press **F5** to test after each major change
- Use the testing checklist from `docs/MAP_DESIGN.md`

**Maintain Symmetry!**
- The map MUST be symmetrical
- If you change one team's base, mirror the change on the other side
- This ensures fair gameplay

**Keep Navigation Clear!**
- Ensure R6 avatars can move everywhere (min 3 studs wide)
- Test pathways thoroughly
- Verify spawn points are accessible

### Before Committing to Git

```bash
# Check what you changed
git status

# Add your changes
git add maps/StarterMap_v1.rbxlx
# or if creating a variant:
git add maps/variants/StarterMap_YourName.rbxlx
git add docs/variants/StarterMap_YourName.md

# Commit with a message
git commit -m "Update map: [what you changed]"

# Push to repository
git push origin branch-name
```

## Troubleshooting

### "Map won't load in Studio"
1. Verify the file path is correct
2. Ensure Roblox Studio is up to date
3. Try restarting Roblox Studio
4. Check if file is corrupted (try a backup)

### "I'm getting stuck in parts/collisions"
1. This usually means obstacles are too close together
2. Increase spacing between obstacles
3. Test with R6 avatar (minimum 3 studs width needed)

### "Performance is slow"
1. Check how many parts in the map (this can impact FPS)
2. Reduce texture resolution if using large textures
3. Simplify complex meshes or combine parts
4. Check Output console for errors

### "Script errors appear in Output"
1. Open Output: **View → Output**
2. Read the error message
3. Check `scripts/` directory to understand what it does
4. Verify all required scripts are in place

### "Safe zones aren't working"
1. Verify `DamageController.lua` is in **ServerScriptService**
2. Verify `SafeZoneVolume.lua` is in safe zone parts
3. Test by taking damage in safe zone - should be blocked

## Quick Reference Commands

In Roblox Studio:
- **F5** - Run/test the game locally
- **Ctrl+S** - Save the map
- **Ctrl+Z** - Undo last action
- **Ctrl+Y** - Redo action
- **Ctrl+Shift+P** - Take screenshot
- **Ctrl+L** - Show/hide script output
- **View → Isometric** - Overhead camera view

## Where to Get Help

**If you need help:**

1. **Understanding the map**: Read `README.md` (main overview)
2. **Understanding the design**: Read `docs/MAP_DESIGN.md`
3. **Exporting/creating variants**: Read `docs/EXPORT_GUIDE.md`
4. **Script questions**: Check `scripts/` directory
5. **Roblox help**: Visit https://developer.roblox.com/

## Key Map Facts

- **Map Size**: 200×200 studs playable area
- **Team Bases**: 40×40 studs each
- **Team 1 Position**: (-80, 5, 0) [Blue]
- **Team 2 Position**: (80, 5, 0) [Red]
- **Midfield Size**: 160×160 studs
- **Safe Zones**: 40×40×20 studs each
- **Spawn Points**: 5 per team
- **Obstacles**: 4-6 walls in midfield
- **Navigation Mesh**: Supports walking, dashing, double jumping
- **R6 Optimization**: All paths minimum 3 studs wide

## Testing the Map

Quick 2-minute test:
1. Load map (F5)
2. Spawn at Team 1 base
3. Move to midfield (check navigation)
4. Reach Team 2 base
5. Return to Team 1 (different route)
6. Check spawn points are accessible
7. Stop test

This verifies basic functionality!

## File Size Reference

- Base map file: ~2.5 MB
- When loaded in Studio: ~50-100 MB in RAM
- Each variant: Similar size

## Next Session

When you come back:
1. Open this guide again (for quick reference)
2. Load the map: `maps/StarterMap_v1.rbxlx`
3. Check the documentation for what you want to do
4. Make your changes
5. Test with F5
6. Commit to git when done

---

**Need more details?** Check the other documentation files:
- `README.md` - Full project overview
- `docs/MAP_DESIGN.md` - Detailed specifications
- `docs/EXPORT_GUIDE.md` - How to create variants
- `maps/README.md` - Map file documentation

**Happy mapping!** 🎮
