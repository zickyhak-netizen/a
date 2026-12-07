# Male 09 Independent Survivor

A separate friendly survivor-bot addon using the supplied Male 09 model.

## Intended behavior
- Do not load the Church Survivor's hostile AI.
- Keep the original Death Toll church encounter untouched.
- Add the Male 09 survivor after the church encounter, and on maps in the other campaigns.
- Use the requested model path: `models/humans/surviors/male_09_01.mdl`.

## Current status
The VScript entry point and bot script are present. The bot script has been made safer: it no longer kills the first arbitrary `npc_survivor` it finds.

**This folder is not yet a complete, tested addon.** The Male 09 model/material files have not been extracted from `male_09 survivor.zip` into this folder, and the original Church Survivor archive has not yet been inspected to identify its exact spawn entity and encounter placement. The current script therefore does not yet reliably replace that custom NPC or guarantee the requested church-room spawn.

## Install
Do not install this folder as a finished addon yet. Extract the model archive into the addon at the requested model path, then finish and test the encounter integration.
