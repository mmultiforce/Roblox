# StarterMap Variant Template

Use this template when creating a new map variant. Copy it to `docs/variants/StarterMap_[YourVariantName].md` and fill in all sections.

---

# StarterMap Variant: [VARIANT NAME]

## Quick Summary
One-sentence description: "A [adjective] variant optimized for [playstyle]"

## Overview
[2-3 paragraph overview of what makes this variant unique and why players should try it]

Example:
> CompactMode is designed for faster, more intense matches. By reducing the map size and minimizing obstacles, players spend more time in direct combat rather than traversing large distances. This variant is perfect for competitive 1v1s and small team matches.

## Key Changes from Base Map

### Layout Changes
- Base separation: [Original: 160 studs] → [New: X studs]
- Map size: [Original: 200×200 studs] → [New: X×X studs]
- Safe zone size: [Original: 40×40×20 studs] → [New: X×X×X studs]

### Obstacle Changes
- Obstacle count: [Original: 4-6 walls] → [New: X walls]
- Obstacle height: [Original: 8-10 studs] → [New: X studs]
- Obstacle placement: [Describe how they're repositioned]

### Route Changes
- Main route length: [Original: ~80 studs] → [New: X studs]
- Flank routes: [Original: 2 main flanks] → [New: X flanks]
- Pathways: [Describe width/accessibility changes]

### Visual Changes
- Color scheme: [Changes to team colors/accents]
- Props: [Changes to environmental decorations]
- Lighting: [Any lighting adjustments]
- Audio: [Any soundtrack changes]

### Spawn Point Changes
- Number of spawns: [Original: 5 per team] → [New: X per team]
- Spawn locations: [Describe new positions]
- Spawn protection: [Duration or safe zone interaction]

## Technical Specifications

### Map Dimensions
- Total area: X × X studs
- Playable area: X × X studs
- Max height: X studs
- Height offset: Y = X

### Performance Metrics
- Part count: [Estimated]
- Face count: [Estimated]
- Texture memory: [Estimated MB]
- Script memory: [Estimated MB]
- Target FPS: 60+
- Player capacity: [X vs X recommended]

### Navigation Mesh
- Coverage: [% of playable area]
- Minimum pathway width: X studs
- Supports dashing: [Yes/No]
- Supports double jump: [Yes/No]

## Gameplay Analysis

### Pacing
- Spawn to first engagement: [X-X seconds]
- Flag capture time (fastest route): [X-X seconds]
- Average match duration: [X-X minutes]
- Engagement frequency: [How often firefights occur]

### Strategic Depth
- Primary strategy: [How the map is typically played]
- Counter-strategies: [Ways to disrupt primary strategy]
- High-ground advantage: [Is it significant? Where?]
- Flag accessibility: [Difficulty of flag capture]

### Playstyle Fit
- Ideal for: [Beginner/Intermediate/Advanced]
- Gameplay mode: [CTF/Team Deathmatch/Elimination/etc.]
- Recommended team size: [X vs X]
- Match format: [Best of X/Single match/Tournament]

## Intended Audience

### Player Type
- Skill level: [Beginner/Intermediate/Advanced/All]
- Preferred playstyle: [Aggressive/Defensive/Balanced/Varied]
- Experience level: [New to game/Casual/Competitive/Speedrunner]

### Gameplay Preferences
- Prefers fast matches: [Yes/No/Optional]
- Likes complex tactics: [Yes/No/Optional]
- Enjoys exploration: [Yes/No/Optional]
- Prefers open combat: [Yes/No/Optional]

## Balance Assessment

### Symmetry Verification
- [ ] Base dimensions identical
- [ ] Flag heights identical
- [ ] Safe zone sizes identical
- [ ] Spawn distances from flag identical
- [ ] Distance to obstacles identical from both sides
- [ ] Obstacle placement symmetrical
- [ ] Visual themes balanced

### Gameplay Balance
- [ ] Spawn-to-engagement time symmetrical
- [ ] No inherent team advantage
- [ ] Flag capture routes equal difficulty
- [ ] Escape routes equivalent
- [ ] Cover distribution fair
- [ ] Sightlines balanced

### Competitive Balance
- [ ] Skill ceiling appropriate
- [ ] Luck factor minimized
- [ ] Strategy diversity possible
- [ ] One playstyle doesn't dominate
- [ ] Comeback opportunities exist

## Testing Checklist

### Functional Testing
- [ ] Map loads without errors
- [ ] Both teams spawn correctly
- [ ] All spawn points accessible
- [ ] Safe zones prevent damage
- [ ] Flags are accessible
- [ ] Navigation mesh covers map
- [ ] No physics glitches

### Gameplay Testing
- [ ] Spawn point distribution fair
- [ ] Movement feels smooth (no getting stuck)
- [ ] R6 avatars navigate comfortably (min 3 studs wide)
- [ ] Dashing ability works (open corridors)
- [ ] Double jumping available (open areas)
- [ ] Sightlines work as intended
- [ ] Obstacles provide good cover

### Performance Testing
- [ ] FPS stable at 60+ (baseline device)
- [ ] FPS stable at 50+ (with 20 players)
- [ ] Load time reasonable (<5 seconds)
- [ ] No memory leaks (test extended play)
- [ ] Audio plays without errors
- [ ] Lighting performs well

### Polish Testing
- [ ] Lighting looks good
- [ ] Textures align properly
- [ ] Props positioned correctly
- [ ] Audio quality acceptable
- [ ] Visual theme consistent
- [ ] Minimap shows reference points
- [ ] No z-fighting or visual artifacts

### Balance Testing
- [ ] 10+ minute gameplay sessions
- [ ] Test as both teams (minimum 2 matches each)
- [ ] Test with varied team compositions
- [ ] Matches feel competitive
- [ ] No single-route dominance
- [ ] Winning not determined by spawns
- [ ] Flag feels appropriately difficult to capture

## Visual Theme

### Color Scheme
- Team 1 (Blue): [RGB or hex color]
  - Primary accent: [Color description]
  - Secondary accent: [Color description]
- Team 2 (Red): [RGB or hex color]
  - Primary accent: [Color description]
  - Secondary accent: [Color description]
- Neutral areas: [Color description]
- Lighting tone: [Cool/Warm/Neutral]

### Environmental Props
- Base decorations: [Types of props, e.g., crates, flags, signs]
- Midfield decorations: [Natural/industrial/themed elements]
- Obstacle aesthetics: [Material/style descriptions]
- Overall aesthetic: [Theme description, e.g., futuristic, medieval, industrial]

### Audio Design
- Background music: [Genre/mood/BPM]
- Ambient sounds: [What types of ambient audio]
- Sound volume: [Relative to other maps]
- Audio context: [How audio fits the theme]

## Comparison to Base Map

### Advantages
1. [How this variant improves on the base map]
2. [Another improvement]
3. [Another improvement]

### Disadvantages
1. [How this variant differs negatively]
2. [Another disadvantage]
3. [Another disadvantage]

### When to Choose This Variant
- Choose CompactMode if you like [reasons]
- Choose CompactMode over OpenSightlines if [comparison]
- Best for [scenario/group/match type]

## Screenshots and Media

### Key Screenshots
- **Thumbnail** (320×180): `/exports/screenshots/StarterMap_[VariantName]_Thumbnail_v1.png`
  - Shows overall map layout
  
- **Overhead View** (isometric): `/exports/screenshots/StarterMap_[VariantName]_Overview_v1.png`
  - Full map with all features visible
  
- **Team 1 Base**: `/exports/screenshots/StarterMap_[VariantName]_Team1_v1.png`
  - Close-up of Team 1 spawn and flag area
  
- **Team 2 Base**: `/exports/screenshots/StarterMap_[VariantName]_Team2_v1.png`
  - Close-up of Team 2 spawn and flag area
  
- **Midfield**: `/exports/screenshots/StarterMap_[VariantName]_Midfield_v1.png`
  - Center area showing obstacles and sightlines

### Video (Optional)
- Gameplay preview: [Link or description]
- Map walkthrough: [Link or description]

## Community Feedback

### Questions for Players
1. Is this variant more fun than the base map? Why or why not?
2. Does the pacing feel right (too fast/slow)?
3. Are the obstacles well-placed for tactical play?
4. Any balance concerns?
5. Would you like to see this as a voting option?

### Vote Below! 👇
Please use reactions to vote:
- ✅ **Yes** - Add this variant to rotation
- ❌ **No** - Don't add this variant
- 💭 **Maybe** - Needs more discussion/tweaks

### Feedback Section
[Comments, suggestions, and feedback from community testing]

---

**Version History:**
- v1.0 (2024-11-13): Initial variant design and implementation

**Created by:** [Your name/handle]

**Map file:** `/maps/variants/StarterMap_[VariantName].rbxlx`

**Last updated:** [Date]

---

## Internal Notes (For Developers)

### Known Issues
- [Any issues being tracked]

### Future Improvements
- [Potential improvements if this variant is accepted]

### Related Variants
- Links to similar variants or predecessors

### Performance Optimizations
- [Things done to optimize performance]

### Next Steps
- [ ] Gather feedback from testers
- [ ] Make adjustments based on feedback
- [ ] Create pull request for voting
- [ ] Prepare final version if accepted
