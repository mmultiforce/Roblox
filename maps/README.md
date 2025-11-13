# Map Files

This directory contains the Roblox map files for the game project.

## File Format

Maps are stored in `.rbxlx` format (XML-based Roblox place files). This format:
- Works well with Git version control
- Allows text-based diffs to show what changed
- Is human-readable when needed
- Compresses well (typically 2-5 MB per map)

## Files

### Base Maps

**StarterMap_v1.rbxlx** - The primary starter map
- Symmetrical layout with two teams bases
- Balanced midfield area with tactical obstacles
- Safe zones that prevent damage
- Optimized for R6 avatars
- Includes spawn points, lighting, and audio setup

Features:
- Map size: 200×200 studs playable area
- Team bases at (-80, 5, 0) and (80, 5, 0)
- 4-6 obstacles in midfield for tactical cover
- 5 spawn points per team
- Safe zones: 40×40×20 studs
- Navigation mesh for movement abilities
- Minimap reference points

See `/docs/MAP_DESIGN.md` for detailed specifications.

### Variants Directory

`variants/` - Contains modified versions of the base map

Each variant is a complete map file optimized for a specific playstyle:
- `StarterMap_CompactMode.rbxlx` - Smaller, faster-paced
- `StarterMap_OpenSightlines.rbxlx` - Fewer obstacles, skill-focused
- `StarterMap_CQCMode.rbxlx` - More obstacles, tactical
- [Additional variants created by the community]

## How to Use These Maps

### Loading in Roblox Studio

1. Open Roblox Studio
2. **File → Open**
3. Navigate to this directory
4. Select desired `.rbxlx` file
5. Click **Open**

### Opening from Command Line (Advanced)

**Windows:**
```bash
start "" "C:\Program Files (x86)\Roblox\Versions\version-xxxxxxxx\RobloxStudio.exe" "map_file.rbxlx"
```

**macOS:**
```bash
open -a "Roblox Studio" map_file.rbxlx
```

**Linux:**
```bash
/path/to/RobloxStudio map_file.rbxlx
```

### Testing the Map

1. Load map in Roblox Studio
2. Press **F5** or click "Run" to test locally
3. Use testing checklist from `/docs/MAP_DESIGN.md`
4. Check Output console (View → Output) for any errors

## Creating Variants

To create a new variant:

1. **Load base map**: `StarterMap_v1.rbxlx`
2. **Make modifications** (layout, obstacles, props, theme)
3. **Test thoroughly** (see checklist in MAP_DESIGN.md)
4. **Save variant**: `StarterMap_[VariantName].rbxlx` to `variants/` folder
5. **Document**: Create documentation file in `/docs/variants/`
6. **Screenshot**: Take screenshots and save to `/exports/screenshots/`
7. **Commit**: Create pull request with new variant

See `/docs/EXPORT_GUIDE.md` for detailed instructions.

## File Structure

```
maps/
├── README.md (this file)
├── StarterMap_v1.rbxlx (main map - 2.5 MB)
├── variants/
│   ├── StarterMap_CompactMode.rbxlx (2.3 MB)
│   ├── StarterMap_OpenSightlines.rbxlx (2.4 MB)
│   ├── StarterMap_CQCMode.rbxlx (2.6 MB)
│   └── [additional variants]
└── .gitkeep (ensures directory stays in git)
```

## Version Control Notes

### Tracking Map Changes

Since `.rbxlx` files are XML-based, changes are tracked meaningfully:
- Props can be added/removed (visible in diff)
- Positions can be modified (visible in diff)
- Colors and materials show in diff
- Scripts show cleanly in diff

### File Size Considerations

- Base map: ~2.5 MB (typical)
- Each variant: ~2-3 MB
- Total with 5 variants: ~12-15 MB

If repository size becomes an issue, consider:
1. Using Git LFS (Large File Storage)
2. Storing only active maps, archiving old ones
3. Using delta compression (Git already does this)

### Committing Map Updates

```bash
# Add map file(s)
git add maps/StarterMap_v1.rbxlx
git add maps/variants/StarterMap_NewVariant.rbxlx

# Commit with descriptive message
git commit -m "Update StarterMap: [changes made]

- Added/modified [specific elements]
- Performance: [improvements or concerns]
- Testing: [what was tested]"

# Push to repository
git push origin branch-name
```

## Quality Assurance

Before committing map changes, verify:

- [ ] Map loads in Roblox Studio without errors
- [ ] Output console shows no warnings or errors
- [ ] All spawn points are accessible
- [ ] Both teams can reach the flag
- [ ] Safe zones work correctly
- [ ] Navigation mesh covers all areas
- [ ] Performance is acceptable (60+ FPS baseline)
- [ ] Lighting looks appropriate
- [ ] Audio plays without errors
- [ ] All props are positioned correctly
- [ ] No stuck spots or collision issues

## Scripting in Maps

Maps can include scripts for gameplay functionality:

### Server Scripts
Place in **ServerScriptService**:
- Game rules and logic
- Damage management (safe zones)
- Gameplay features

### Local Scripts
Place in **StarterGui** or **StarterPlayer**:
- UI elements
- Client-side feedback
- Visual effects

### Module Scripts
Place in **ServerScriptService** or **ReplicatedStorage**:
- Shared utilities
- Constants and configuration
- Reusable functions

See `/scripts/` directory for example scripts.

## Updating Existing Maps

To update a map (e.g., bug fixes, balance changes):

1. **Load the map** from `maps/` directory
2. **Make changes**
3. **Test thoroughly**
4. **Save** (Ctrl+S) - this overwrites the .rbxlx file
5. **Commit** with descriptive message about changes

The .rbxlx format will show exactly what changed in Git.

## Exporting New Maps

To export an existing place as a map:

1. In Roblox Studio: **File → Save As**
2. Choose format: **RBXLX** (XML Format)
3. File name: `StarterMap_[Name]_v[Version].rbxlx`
4. Save location: This `maps/` directory
5. Click **Save**

## File Backup

To backup maps (optional but recommended):

```bash
# Create backup of current maps
cp maps/StarterMap_v1.rbxlx maps/backups/StarterMap_v1_backup_$(date +%Y%m%d).rbxlx

# Commit backup
git add maps/backups/
git commit -m "Backup maps before major changes"
```

## Troubleshooting

### Map won't open in Studio
- Verify file is valid `.rbxlx` format
- Check file isn't corrupted (try loading backup)
- Ensure Roblox Studio is up to date
- Try restarting Roblox Studio

### File too large to load
- Close other programs to free memory
- Restart Roblox Studio
- Try on a machine with more RAM
- Consider optimizing the map (remove unused parts/textures)

### Changes not saved
- Press Ctrl+S to explicitly save
- Check file permissions in directory
- Verify disk has free space
- Try saving with different filename first

## Resources

- **Main README**: `/README.md`
- **Map Design Guide**: `/docs/MAP_DESIGN.md`
- **Export Guide**: `/docs/EXPORT_GUIDE.md`
- **Variant Template**: `/docs/VARIANT_TEMPLATE.md`
- **Scripts**: `/scripts/`
- **Screenshots**: `/exports/screenshots/`

## FAQ

**Q: Can I edit maps directly in the repository?**
A: Yes! Load the .rbxlx file in Roblox Studio, make changes, save, and commit.

**Q: How do I create a new variant?**
A: See `/docs/EXPORT_GUIDE.md` for step-by-step instructions.

**Q: What's the best way to share map feedback?**
A: Create an issue on GitHub describing the feedback, or comment on the variant's PR.

**Q: How often should I update maps?**
A: Update as needed for bug fixes or balance changes. New variants can be added anytime.

**Q: Can I use other Roblox assets in maps?**
A: Yes, but ensure:
- Assets are from Roblox (not external)
- You have proper permissions
- Asset IDs are recorded for reference
- Document any unusual or custom assets

---

**Last updated:** 2024-11-13
**Maintained by:** Game Development Team
