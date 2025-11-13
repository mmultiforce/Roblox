# Starter Map Implementation Checklist

Use this checklist to track your progress through map creation and validation.

## Phase 1: Planning & Preparation

### Documentation Review
- [ ] Read README.md (main overview)
- [ ] Read QUICK_START.md (5-15 min intro)
- [ ] Skim IMPLEMENTATION_GUIDE.md (understand structure)
- [ ] Review docs/MAP_DESIGN.md (specifications)
- [ ] Note key coordinates and measurements

### Environment Setup
- [ ] Download Roblox Studio (if not already installed)
- [ ] Verify Roblox Studio starts correctly
- [ ] Familiarize with UI (Explorer, Properties, Output)
- [ ] Understand basic editing (Part creation, positioning)
- [ ] Know how to run tests (F5 key)

## Phase 2: Map Construction

### Part 2: Team Bases
- [ ] Create Team 1 Base platform (-80, 5, 0) [Blue, 40×40×2]
- [ ] Create Team 1 Flag platform (-80, 15, 0) [Blue, 8×8×1]
- [ ] Create Team 2 Base platform (80, 5, 0) [Red, 40×40×2]
- [ ] Create Team 2 Flag platform (80, 15, 0) [Red, 8×8×1]

### Part 2: Spawn Points (Team 1)
- [ ] Create Spawn_A at (-80, 7, -5) [Team 1]
- [ ] Create Spawn_B at (-85, 7, -10) [Team 1]
- [ ] Create Spawn_C at (-75, 7, -10) [Team 1]
- [ ] Create Spawn_D at (-90, 7, 0) [Team 1]
- [ ] Create Spawn_E at (-70, 7, 0) [Team 1]

### Part 2: Spawn Points (Team 2)
- [ ] Create Spawn_A at (80, 7, 5) [Team 2]
- [ ] Create Spawn_B at (85, 7, 10) [Team 2]
- [ ] Create Spawn_C at (75, 7, 10) [Team 2]
- [ ] Create Spawn_D at (90, 7, 0) [Team 2]
- [ ] Create Spawn_E at (70, 7, 0) [Team 2]

### Part 2: Safe Zones
- [ ] Create Team 1 Safe Zone at (-80, 12, 0) [40×40×20, transparent]
- [ ] Create Team 2 Safe Zone at (80, 12, 0) [40×40×20, transparent]
- [ ] Verify CanCollide = false for both

### Part 3: Midfield
- [ ] Create Midfield Ground at (0, 4, 0) [160×160×1, Grass]
- [ ] Create Route 1A at (-50, 4.5, 0) [60×1×10]
- [ ] Create Route 1B at (-70, 4.5, 30) [20×1×20]
- [ ] Create Route 1C at (-70, 4.5, -30) [20×1×20]
- [ ] Create Route 2A at (50, 4.5, 0) [60×1×10] [Mirrored]
- [ ] Create Route 2B at (70, 4.5, -30) [20×1×20] [Mirrored]
- [ ] Create Route 2C at (70, 4.5, 30) [20×1×20] [Mirrored]

### Part 4: Obstacles
- [ ] Create WallA at (-30, 5, -20) [15×10×3]
- [ ] Create WallB at (30, 5, 20) [15×10×3] [Mirrored]
- [ ] Create WallC at (-15, 5, 40) [12×8×3]
- [ ] Create WallD at (15, 5, -40) [12×8×3] [Mirrored]
- [ ] Create WallE at (0, 5, 0) [10×6×3] [Optional]

### Part 5: Lighting Configuration
- [ ] Set Lighting.Ambient to (0.5, 0.5, 0.5)
- [ ] Set Lighting.Brightness to 2
- [ ] Set Lighting.ClockTime to 14
- [ ] Add Atmosphere with Density 0.3
- [ ] Verify lighting looks appropriate

### Part 5: Audio Setup
- [ ] Create Sound in SoundService
- [ ] Set SoundId to valid Roblox audio asset
- [ ] Set Volume to 0.3
- [ ] Set Looped to true
- [ ] Test audio playback

### Part 6: Scripts Setup
- [ ] Create script in ServerScriptService
- [ ] Name it: DamageController
- [ ] Copy code from scripts/DamageController.lua
- [ ] Save script
- [ ] Create script in Team1_SafeZone part
- [ ] Name it: SafeZoneScript
- [ ] Copy code from scripts/SafeZoneVolume.lua
- [ ] Save script
- [ ] Create script in Team2_SafeZone part
- [ ] Name it: SafeZoneScript
- [ ] Copy code from scripts/SafeZoneVolume.lua
- [ ] Save script

## Phase 3: Testing

### Functional Testing
- [ ] Press F5 to run map
- [ ] Verify spawn at a spawn location
- [ ] Can move with WASD
- [ ] Can jump with Space
- [ ] Can see both team bases
- [ ] Can see midfield obstacles
- [ ] Can reach other team's base
- [ ] No console errors or warnings
- [ ] Press Stop to exit test

### Navigation Testing
- [ ] From Team 1 spawn → reach Team 2 base ✓
- [ ] From Team 2 spawn → reach Team 1 base ✓
- [ ] Use left flank route (accessible) ✓
- [ ] Use right flank route (accessible) ✓
- [ ] Use center route (accessible) ✓
- [ ] No areas where character gets stuck
- [ ] Obstacles provide good cover

### Safe Zone Testing
- [ ] Run F5 again
- [ ] Walk into Team 1 safe zone (blue area)
- [ ] Check Output console for safe zone messages
- [ ] Leave safe zone
- [ ] Check messages appear/disappear
- [ ] Repeat for Team 2 safe zone

### Symmetry Verification
- [ ] Base positions mirrored correctly
  - Team 1: (-80, 5, 0) ↔ Team 2: (80, 5, 0)
- [ ] Safe zones mirrored correctly
  - Team 1: (-80, 12, 0) ↔ Team 2: (80, 12, 0)
- [ ] Spawn points mirrored correctly
- [ ] Obstacles placed symmetrically
- [ ] Route connections equivalent

### Performance Check
- [ ] FPS remains stable in test (should see counter)
- [ ] No lag spikes during movement
- [ ] No lag entering/leaving safe zones
- [ ] Loading time reasonable (<10 seconds)

## Phase 4: Optimization & Polish

### Visual Polish
- [ ] Colors are distinct (Blue vs Red clear)
- [ ] Lighting is not too dark or bright
- [ ] All parts aligned properly (no gaps)
- [ ] Materials are consistent per type
- [ ] Spawn locations look correct

### Navigation Mesh
- [ ] View → Navigation Mesh (in Studio)
- [ ] Green areas show walkable surfaces
- [ ] Mesh covers all bases
- [ ] Mesh covers all midfield routes
- [ ] No dead zones or unreachable areas

### Performance Optimization
- [ ] Count total parts (should be <1000)
- [ ] Check Part list for unnecessary items
- [ ] Combine similar parts if many
- [ ] Verify script efficiency
- [ ] Test FPS with dummy players

## Phase 5: Final Testing

### Complete Gameplay Test (15+ minutes)
- [ ] Run game (F5)
- [ ] Spawn and explore as Team 1
- [ ] Navigate to Team 2 base via multiple routes
- [ ] Test all 5 spawn points for Team 1
- [ ] Return to Team 1 base
- [ ] Repeat for Team 2 (different routes)
- [ ] Stand in safe zones (should prevent damage if scripts work)
- [ ] Check balance (similar travel times from both sides)
- [ ] Stop test

### Checklist from MAP_DESIGN.md
- [ ] Map loads without errors
- [ ] Both teams spawn correctly
- [ ] Safe zones prevent damage (test with damage script)
- [ ] Flags are accessible and capture-able
- [ ] Clear sightlines from bases to midfield
- [ ] Navigation mesh covers all playable areas
- [ ] R6 avatars navigate comfortably (no getting stuck)
- [ ] Dashing ability works across open areas
- [ ] Double jumping available in open spaces
- [ ] Lighting is appropriate (not too dark/bright)
- [ ] Audio plays without errors
- [ ] Minimap shows reference points correctly
- [ ] Performance: Stable FPS on target devices
- [ ] No physics glitches or collision issues

## Phase 6: Documentation & Export

### Screenshot Capture
- [ ] Take thumbnail screenshot (overhead view)
- [ ] Take overview screenshot (isometric full map)
- [ ] Take Team 1 base close-up
- [ ] Take Team 2 base close-up
- [ ] Take midfield overview
- [ ] Save all as .png files in exports/screenshots/

### Map Export
- [ ] In Studio: File → Save As
- [ ] Name: StarterMap_v1
- [ ] Format: RBXLX (XML)
- [ ] Location: /home/engine/project/maps/
- [ ] Click Save
- [ ] Verify file created (check size ~2-3 MB)

### Documentation Update
- [ ] Create doc in docs/variants/ if creating variant
- [ ] Or document improvements if updating base map
- [ ] Use VARIANT_TEMPLATE.md as guide
- [ ] Include balance notes
- [ ] Include testing results
- [ ] Include screenshot references

### Version Control
- [ ] `git add .` (stage all changes)
- [ ] `git commit -m "Add starter map: [description]"`
- [ ] `git push origin feat-starter-map-*`

## Phase 7: Post-Implementation

### Community Preparation
- [ ] Create PR with map and documentation
- [ ] Include screenshots in PR
- [ ] Write description of map
- [ ] Ask for feedback and votes
- [ ] Set up feedback collection

### Variant Planning
- [ ] Identify potential variants
- [ ] Document variant ideas
- [ ] Assign priority/order
- [ ] Plan community voting

### Feedback Collection
- [ ] Gather player feedback
- [ ] Document balance concerns
- [ ] Note performance issues
- [ ] Track feature requests

## Troubleshooting Checklist

### Map Won't Load
- [ ] Verify file path is correct
- [ ] Restart Roblox Studio
- [ ] Check if file is corrupted (compare size)
- [ ] Try loading from backup

### Parts Don't Align
- [ ] Double-check Position values
- [ ] Verify Size properties (half extends from center)
- [ ] Check Y position accounts for height
- [ ] Use Move Tool (M key) for fine positioning

### Can't Reach Areas
- [ ] Measure pathway width (should be >3 studs)
- [ ] Check for collision issues
- [ ] Verify parts are not floating
- [ ] Use Studio visualization to find obstacles

### Scripts Have Errors
- [ ] Check Output console (View → Output)
- [ ] Copy code again from scripts/ directory
- [ ] Verify script is in correct parent
- [ ] Look for missing semicolons or brackets

### Performance Issues
- [ ] Count parts (might be too many)
- [ ] Check for infinite loops in scripts
- [ ] Reduce texture resolution
- [ ] Combine parts where possible

## Quick References

### Key Coordinates
- Team 1 Base: (-80, 5, 0)
- Team 1 Flag: (-80, 15, 0)
- Team 2 Base: (80, 5, 0)
- Team 2 Flag: (80, 15, 0)
- Midfield Center: (0, 0, 0)

### Part Sizes
- Base Platform: 40×40×2
- Flag Platform: 8×8×1
- Spawn Points: 5×5×3
- Safe Zone: 40×40×20
- Midfield Ground: 160×160×1
- Obstacles: 15×10×3 or 12×8×3

### Key File Locations
- Base Map: maps/StarterMap_v1.rbxlx
- Design Doc: docs/MAP_DESIGN.md
- Implementation: IMPLEMENTATION_GUIDE.md
- Scripts: scripts/*.lua
- Screenshots: exports/screenshots/

### Keyboard Shortcuts
- F5 = Run/Test
- Ctrl+S = Save
- Ctrl+Z = Undo
- Ctrl+Y = Redo
- M = Move Tool
- R = Rotate Tool
- Ctrl+Shift+P = Take Screenshot

## Status Tracking

### Overall Progress
- [ ] Phase 1: Planning (0%)
- [ ] Phase 2: Construction (0%)
- [ ] Phase 3: Testing (0%)
- [ ] Phase 4: Optimization (0%)
- [ ] Phase 5: Final Testing (0%)
- [ ] Phase 6: Export (0%)
- [ ] Phase 7: Community (0%)

**Start Date**: ________________
**Expected Completion**: ________________
**Actual Completion**: ________________

## Sign-Off

- **Map Created By**: ________________
- **Tested By**: ________________
- **Date Completed**: ________________
- **Final Notes**: ________________

---

**Estimated Time: 4-6 hours total**
- Planning: 30 minutes
- Construction: 2-3 hours
- Testing: 1-2 hours
- Optimization: 30 minutes
- Export: 30 minutes

**Good luck! 🎮**
