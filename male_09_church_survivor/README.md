# Male 09 Independent Survivor

A standalone Left 4 Dead 2 addon that adds a friendly Male 09 survivor bot. It does not execute the Church Survivor's hostile AI and does not hijack or modify a Charger player.

## Intended behavior
- Leave the first three Death Toll maps unchanged.
- Spawn the friendly bot on `c10m4_mainstreet`, the Death Toll church map.
- Spawn the bot on maps in the other campaigns as well.
- Use the supplied Male 09 model at `models/humans/surviors/male_09_01.mdl`.
- Use the game's normal survivor-bot AI so the bot is on the survivor team.

## Current implementation
- The VScript entry point loads `male09_survivor_bot.nut`.
- The bot is created with `Director.CreateSurvivorBot`, not by taking over a Charger.
- Spawn attempts retry briefly while map entities or the Director are initializing.
- Existing Male 09 bots are checked before another one is created.

## Important installation note
The model archive `male_09 survivor.zip` is stored at the repository root, but its model and material files still need to be extracted into this addon's matching `models/` and `materials/` paths. The model path above is the path recorded for the supplied model; verify it against the extracted archive if the model appears as an error model.

## Spawn-location note
On the Death Toll church map, the script looks for a map entity with a name containing `church` and uses its origin. If the map does not expose such an entity, it falls back to an `info_survivor_position` marker. That fallback is functional but may not be the exact church-room location. Other maps use a survivor spawn marker, with a nearby-survivor fallback.

This implementation has not been runtime-tested in Left 4 Dead 2. In particular, the church-room marker and supplied model path must be verified in-game before calling the addon finished.
