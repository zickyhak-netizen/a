# Male 09 - Independent Survivor Bot

A Left 4 Dead 2 addon that adds a separate friendly survivor bot using the Male 09 model.

## Behavior
- Uses a normal friendly survivor bot with Nick's stock survivor AI as its base.
- On Death Toll's church map (`c10m4_mainstreet`), captures the Church Survivor NPC's position and removes that hostile NPC, then creates the friendly bot there.
- On other maps, creates the bot at a survivor start position so it can accompany the team.
- Checks for an existing Male 09 survivor first to avoid creating duplicates across map transitions.
- Does not load or reproduce the Church Survivor's hostile behavior or survivor-targeting logic.

## Model files
The source archive `male_09 survivor.zip` is stored in the repository root. Extract its contents into this addon folder, preserving its `models`, `materials`, and other asset folders.

The VScript expects the compiled model at:
`models/survivors/survivor_gambler.mdl`

If the archive uses another compiled model path, change `MALE09_BOT_MODEL` in `scripts/vscripts/male09_survivor_bot.nut` to match.

## Install
Copy this folder into:
`Left 4 Dead 2/left4dead2/addons/`

The Church Survivor decompilation archive in the repository root is reference material only. Its hostile behavior is not used.
