# RagdollRespawn System

A comprehensive ragdoll respawn system for Roblox R6 characters that provides realistic physics-based ragdoll effects, automatic respawning, and death camera functionality.

## Features

- **R6 Character Ragdoll Physics**: Converts Motor6D joints to BallSocketConstraints for realistic ragdoll behavior
- **Server-Authoritative Death Camera**: Victim's camera follows attacker during ragdoll duration
- **Automatic Respawn System**: Players respawn at available spawn points after configurable duration
- **Safe Zone Support**: Ragdoll is prevented in designated safe zones
- **Flag System Integration**: Flags are dropped on ragdoll and reset on respawn
- **Combat System Integration**: Triggers from tackles or combat damage events
- **Character Class Support**: Different ragdoll behaviors for different character classes
- **Comprehensive Configuration**: Extensive configuration options for customization
- **Testing Suite**: Built-in testing system to verify all functionality

## Installation

1. Place all files from the `src` directory into your Roblox project
2. Configure the system using the `RagdollConfig.lua` file
3. Set up the integration script according to your game's needs

## Quick Start

### Basic Setup

```lua
-- In a server script
local RagdollRespawn = require(script.Parent.RagdollRespawn)
local ragdollSystem = RagdollRespawn.new()

-- Add safe zones
local safeZone = workspace.SafeZonePart
ragdollSystem:addSafeZone(safeZone)
```

### Triggering Ragdoll

```lua
-- From a tackle
local attacker = game.Players.Player1
local victim = game.Players.Player2
ragdollSystem:handleTackle(attacker, victim)

-- From combat damage
local damage = 15
ragdollSystem:handleCombatDamage(attacker, victim, damage)
```

### Client-Side Interaction

```lua
-- In a local script
local RagdollClient = require(script.Parent.RagdollRespawnClient)

-- Trigger a tackle on nearby player
RagdollClient.tacklePlayer(nearbyPlayer)

-- Trigger ragdoll from combat
RagdollClient.triggerRagdollOnPlayer(targetPlayer, 20)
```

## Configuration

### Main Settings

```lua
-- In RagdollConfig.lua
RagdollConfig.SETTINGS = {
    RAGDOLL_DURATION = 3,        -- Seconds before respawn
    TACKLE_RANGE = 10,           -- Maximum tackle distance
    DAMAGE_THRESHOLD = 10,        -- Minimum damage to trigger ragdoll
    TACKLE_COOLDOWN = 2,          -- Seconds between tackles
    -- ... more settings
}
```

### Character Classes

```lua
RagdollConfig.CHARACTER_CLASSES = {
    Default = {
        RAGDOLL_DURATION = 3,
        JOINT_STRENGTH = 100,
        RESISTANCE = 1.0,
    },
    Tank = {
        RAGDOLL_DURATION = 2,
        JOINT_STRENGTH = 150,
        RESISTANCE = 0.7,  -- 30% damage reduction
    },
    Scout = {
        RAGDOLL_DURATION = 4,
        JOINT_STRENGTH = 80,
        RESISTANCE = 1.2,  -- 20% increased damage
    },
}
```

### Joint Limits

```lua
RagdollConfig.JOINT_LIMITS = {
    Head = {
        UpperAngle = 45,
        LowerAngle = -45,
        TwistUpperAngle = 30,
        TwistLowerAngle = -30,
    },
    -- ... other joints
}
```

## Integration Guide

### Combat System

```lua
-- Connect to your existing damage system
local damageEvent = ReplicatedStorage.DamageEvent
damageEvent.OnServerEvent:Connect(function(attacker, victim, damage)
    if damage >= RagdollConfig:getSetting("DAMAGE_THRESHOLD") then
        ragdollSystem:handleCombatDamage(attacker, victim, damage)
    end
end)
```

### Flag System

```lua
-- Integrate with your flag system
ragdollSystem.dropFlag = function(player)
    if flagService.hasFlag(player) then
        flagService.dropFlag(player)
    end
end

ragdollSystem.resetFlag = function(player)
    if flagService.hasDroppedFlag(player) then
        flagService.returnFlagToBase(player)
    end
end
```

### Safe Zones

```lua
-- Create safe zones in workspace
local safeZone = Instance.new("Part")
safeZone.Name = "SafeZone"
safeZone.Size = Vector3.new(20, 1, 20)
safeZone.Position = Vector3.new(0, 0, 0)
safeZone.Anchored = true
safeZone.CanCollide = false
safeZone.Parent = workspace

ragdollSystem:addSafeZone(safeZone)
```

## API Reference

### RagdollRespawn Module

#### Methods

- `new()` - Creates a new ragdoll system instance
- `addSafeZone(zone)` - Adds a safe zone where ragdoll is prevented
- `triggerRagdoll(victimCharacter, attacker)` - Manually triggers ragdoll
- `handleTackle(attacker, victim)` - Handles tackle-based ragdoll
- `handleCombatDamage(attacker, victim, damage)` - Handles damage-based ragdoll
- `setupCharacter(character)` - Sets up a character for ragdoll support

#### Configuration

- `setConfig(key, value)` - Sets a configuration value
- `getConfig(key)` - Gets a configuration value

### RagdollClient Module

#### Methods

- `triggerRagdollOnPlayer(targetPlayer, damage)` - Triggers ragdoll on target
- `tacklePlayer(targetPlayer)` - Attempts to tackle target player
- `setTackleKey(key)` - Sets the tackle input key
- `setCooldown(seconds)` - Sets tackle cooldown duration

## Testing

Run the built-in test suite to verify system functionality:

```lua
local RagdollTester = require(script.Parent.RagdollTester)
local tester = RagdollTester.new()
tester:runAllTests()
```

The test suite includes:
- Basic ragdoll functionality
- Safe zone behavior
- Simultaneous hit handling
- Player rejoin scenarios
- Flag drop/reset behavior
- Camera behavior
- Respawn logic
- Configuration validation

## File Structure

```
src/
├── RagdollRespawn.lua          # Main ragdoll system module
├── RagdollRespawnServer.lua    # Server-side initialization
├── RagdollRespawnClient.lua    # Client-side interactions
├── RagdollConfig.lua           # Configuration settings
├── RagdollIntegration.lua      # Integration examples
└── RagdollTester.lua           # Testing suite
```

## Performance Considerations

- Ragdoll constraints are automatically cleaned up after respawn
- Safe zone checks are optimized with configurable intervals
- Camera transitions are handled efficiently
- Memory usage is minimized through proper cleanup

## Troubleshooting

### Common Issues

1. **Ragdoll not triggering**: Check if characters are in safe zones or if damage threshold is met
2. **Constraints not working**: Ensure characters are R6 with proper Motor6D joints
3. **Camera not following**: Verify attacker character has a valid Humanoid
4. **Flags not dropping**: Check flag system integration setup

### Debug Mode

Enable debug logging by setting:

```lua
RagdollConfig:setSetting("DEBUG_MODE", true)
```

## Contributing

When extending the system:
1. Follow the existing code patterns and naming conventions
2. Add appropriate error handling
3. Update configuration options as needed
4. Add tests for new functionality
5. Update documentation

## License

This system is provided as-is for educational and development purposes.