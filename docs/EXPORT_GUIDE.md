# Map Export and Variant Guide

## Exporting Your Map

### Step 1: Prepare the Map
Before exporting, ensure:
1. All scripts are working (check Output for errors)
2. Safe zones are functional
3. Lighting and audio are configured
4. Navigation mesh is generated
5. All spawn points are accessible
6. No missing assets or broken references

### Step 2: Save in Roblox Studio
```
File → Save (Ctrl+S)
```

### Step 3: Export as .rbxlx (Recommended)
**Why .rbxlx?**
- XML-based format, works better with Git/version control
- Human-readable structure (can diff changes)
- Easier to identify property changes
- Smaller file sizes in most cases

**Steps:**
1. In Roblox Studio: **File → Save As**
2. Name: `StarterMap_v1.rbxlx` (or appropriate version)
3. Folder: `/maps/` directory
4. Format: RBXLX (XML Format)
5. Click **Save**

### Step 4: Verify Export
```bash
# Check file was created and has reasonable size
ls -lh /home/engine/project/maps/StarterMap_v1.rbxlx

# Should see something like:
# -rw-r--r-- 1 user user 2.5M Nov 13 12:34 StarterMap_v1.rbxlx
```

## Map File Organization

```
/home/engine/project/
├── maps/
│   ├── StarterMap_v1.rbxlx          (Base version)
│   ├── README_MAPS.md               (This file - copy to maps folder)
│   └── variants/
│       ├── StarterMap_CompactMode.rbxlx
│       ├── StarterMap_OpenSightlines.rbxlx
│       ├── StarterMap_CQCMode.rbxlx
│       └── VARIANTS_README.md
├── docs/
│   ├── MAP_DESIGN.md               (Design specifications)
│   ├── EXPORT_GUIDE.md             (This file)
│   └── VARIANT_TEMPLATE.md         (Template for new variants)
├── scripts/
│   ├── SafeZoneVolume.lua          (Safe zone script)
│   └── DamageController.lua        (Damage management script)
└── exports/
    └── screenshots/
        ├── thumbnail.png            (320x180 for previews)
        ├── map_overview.png         (Overhead view)
        ├── team1_base.png           (Close-up)
        └── team2_base.png           (Close-up)
```

## Creating a Map Variant

### What is a Variant?
A variant is a modified version of the base map designed for different gameplay styles or experimental layouts. Variants allow players to vote on different map experiences.

### Step 1: Load the Base Map
1. Open Roblox Studio
2. **File → Open**
3. Select `maps/StarterMap_v1.rbxlx`
4. Let it fully load

### Step 2: Make Your Modifications
Examples of variant changes:

**Compact Mode** (Faster, smaller map):
- Reduce map size: 160×160 studs (from 200×200)
- Move bases closer: Team 1 at (-60, 5, 0), Team 2 at (60, 5, 0)
- Reduce safe zone size: 30×30×15 studs
- Fewer obstacles (3 instead of 4-6)
- More direct midfield routes

**Open Sightlines** (Skill-focused):
- Remove or minimize obstacles
- Create slightly wider pathways
- Increase flag visibility from bases
- Add elevated walkways for vantage points

**Close Quarters Mode** (Tactical):
- Add more obstacles (6-8 walls)
- Create narrow corridors
- More cover-based gameplay
- Tighter base designs

**Seasonal Theme** (Holiday):
- Keep layout identical
- Change colors and props
- Winter: Icy blue, snow effects
- Halloween: Orange/purple, spooky props
- Summer: Bright, tropical theme

### Step 3: Test Your Variant
```
Test in Studio:
1. Click "Run" or press F5
2. Spawn as both teams
3. Test navigation and movement
4. Verify safe zones work
5. Check spawn point functionality
6. Test flag accessibility
7. Verify performance
```

### Step 4: Document Your Variant
Create a file: `docs/variants/StarterMap_[VariantName].md`

**Template:**
```markdown
# StarterMap Variant: [Variant Name]

## Overview
[Brief description of what this variant offers]

## Key Changes from Base Map
- Change 1: [Description]
- Change 2: [Description]
- Change 3: [Description]

## Balance Notes
- Spawn to engagement time: [X seconds]
- Flag capture time (fastest): [X seconds]
- Intended playstyle: [Description]
- Difficulty level: [Beginner/Intermediate/Advanced]

## Visual Theme
- Color scheme: [Colors]
- Props: [Types of environmental decorations]
- Audio: [Music style/changes]

## Performance
- Part count: [Number]
- FPS (target): [60+]
- Memory: [Estimate]

## Intended Audience
- Target players: [Who this variant is for]
- Play mode: [CTF/Team Deathmatch/etc.]
- Skill level: [Beginner/Intermediate/Advanced]

## Testing Checklist
- [ ] Map loads without errors
- [ ] Both teams spawn correctly
- [ ] Navigation mesh covers all areas
- [ ] R6 avatars navigate comfortably
- [ ] All spawn points accessible
- [ ] Safe zones functional
- [ ] Flag accessible from both bases
- [ ] No severe performance issues
- [ ] All props positioned correctly
- [ ] Lighting appropriate
- [ ] Audio plays correctly

## Community Feedback
[Section for players to leave feedback and suggestions]

## Screenshots
- Thumbnail: [filename]
- Overview: [filename]
- Team1 perspective: [filename]
- Team2 perspective: [filename]
- Midfield: [filename]
```

### Step 5: Save the Variant
1. **File → Save As**
2. Name: `StarterMap_[VariantName].rbxlx`
3. Path: `maps/variants/`
4. Format: RBXLX
5. Click **Save**

### Step 6: Create Screenshots

#### Taking Screenshots in Roblox Studio
1. **View → Camera → Isometric** (for overhead views)
2. Position camera to show interesting angles
3. **Ctrl+Shift+P** (or View menu) to take screenshot
4. Save as `.png` in `exports/screenshots/`

**Recommended Screenshots:**
1. **Thumbnail** (320×180): Overall map view
2. **Overview**: Isometric view showing full map
3. **Team 1 Base**: Close-up of Team 1 spawn/flag area
4. **Team 2 Base**: Close-up of Team 2 spawn/flag area
5. **Midfield**: Center area showing obstacles/sightlines

#### Screenshot Naming Convention
```
StarterMap_[VariantName]_[Type]_v1.png

Examples:
- StarterMap_CompactMode_Thumbnail_v1.png
- StarterMap_CompactMode_Overview_v1.png
- StarterMap_CompactMode_Team1_v1.png
- StarterMap_CompactMode_Midfield_v1.png
```

## Version Control Integration

### Committing Your Variant
```bash
cd /home/engine/project

# Add variant map and documentation
git add maps/variants/StarterMap_[VariantName].rbxlx
git add docs/variants/StarterMap_[VariantName].md
git add exports/screenshots/StarterMap_[VariantName]_*.png

# Create branch for variant (if not already on variant branch)
git checkout -b map-variant-[variantname]

# Commit with descriptive message
git commit -m "Add StarterMap variant: [Variant Name]

- Map layout: [key changes]
- Playstyle: [focus]
- Screenshots: [how many]
- See docs/variants/StarterMap_[VariantName].md for details"

# Push branch
git push origin map-variant-[variantname]
```

### Pull Request for Variant
**Template for PR description:**
```
## New Map Variant: [Variant Name]

### Description
[What this variant is, what it offers]

### Files Changed
- `maps/variants/StarterMap_[VariantName].rbxlx` - Map file
- `docs/variants/StarterMap_[VariantName].md` - Documentation
- Screenshots in `exports/screenshots/`

### Key Features
- [Feature 1]
- [Feature 2]
- [Feature 3]

### Testing
- [x] Map loads without errors
- [x] Gameplay tested (10+ minutes)
- [x] All spawn points functional
- [x] Navigation mesh verified
- [x] Performance acceptable (60+ FPS)

### Playstyle
[Describe how this map plays differently]

### Balance Notes
[Any balance concerns or advantages for certain strategies]

### Vote Here! 👇
React with:
- ✅ for yes, add this variant
- ❌ for no, don't add this variant
- 💭 for maybe, needs more discussion
```

## Iteration Process

### Community Voting Workflow
1. **Submission Phase** (1 week):
   - Variant creator submits PR with map and documentation
   - Screenshots visible in PR
   - Community can test the map

2. **Feedback Phase** (3-5 days):
   - Players comment on balance, fun factor, performance
   - Creator can make adjustments
   - Voting reactions collected

3. **Decision Phase** (1-2 days):
   - Tallied votes from community
   - Maintainers assess feedback
   - Merge or close PR

4. **Implementation Phase** (optional):
   - If accepted, map goes into rotation
   - Labeled as "Active Variant"
   - Tracked for play statistics

### Refinement Between Iterations
After a variant has been played:
1. Collect player feedback
2. Review play statistics (if available)
3. Identify balance issues
4. Create updated version: `StarterMap_[VariantName]_v2.rbxlx`
5. Document changes
6. Submit as update

## Troubleshooting

### Map Won't Save
- Ensure `/maps/` and `/maps/variants/` directories exist
- Check disk space
- Verify write permissions
- Try saving to different location first

### File Too Large
- Remove unused assets/props
- Optimize textures
- Delete old backups in Studio
- Use RBXLX format instead of RBXL

### Git Shows Large Diff
- RBXLX files can have large diffs for small changes
- This is normal - XML structure causes larger line changes
- Consider using `.gitattributes` for binary diffs if needed

### Performance Issues
- Reduce part count (combine meshes)
- Optimize scripts (remove debug code)
- Reduce texture sizes
- Minimize script complexity
- Use terrain instead of many individual parts where possible

## Best Practices

### Design
1. **Always maintain symmetry** - Core design principle
2. **Test thoroughly** - 15+ minute play sessions
3. **Document changes** - Future maintainers will appreciate clarity
4. **Keep base map stable** - Major changes → new variant

### Technical
1. **Save frequently** - Before major changes
2. **Use clear naming** - File names should indicate content
3. **Version your variants** - Use v1, v2, v3 if iterating
4. **Include metadata** - Difficulty, playstyle, dates

### Community
1. **Get feedback early** - Share WIP versions informally first
2. **Welcome suggestions** - Good feedback makes better maps
3. **Document voting** - Show why decisions were made
4. **Archive old variants** - Keep history of what was tried

## Advanced: Using Rojo for Development

For advanced development, consider using Rojo for source control:

```bash
# Install Rojo
cargo install rojo

# Initialize Rojo project
rojo init StarterMap

# Serve for live updates
rojo serve

# Build for release
rojo build -o StarterMap_v1.rbxlx
```

See [Rojo documentation](https://rojo.space/) for details.

## Resources

- Roblox Studio: https://www.roblox.com/create
- Map Design Guide: `/docs/MAP_DESIGN.md`
- Variant Template: `/docs/VARIANT_TEMPLATE.md`
- Scripts: `/scripts/`
- Base Map: `/maps/StarterMap_v1.rbxlx`

---

**Questions?** Check MAP_DESIGN.md or README.md in the project root.
