# Male 09 Independent Survivor

A separate friendly survivor bot using the supplied Male 09 model.

## Behavior
- Uses the Church Survivor encounter as the placement reference on Death Toll's church map (`c10m4_mainstreet`).
- Replaces the hostile Church Survivor NPC with a normal friendly survivor bot. The Church Survivor's hostile behavior script is not included.
- The bot should travel with the team into Death Toll's next map.
- On other campaigns, it is added as a normal friendly survivor when the map starts, unless a Male 09 bot is already present.
- Uses the requested model path: `models/humans/surviors/male_09_01.mdl`.

## Model assets
The model and its materials must be installed at the path above. The source archive `male_09 survivor.zip` remains in the repository root; its contents still need to be extracted into the addon folder before this is a self-contained install.

## Install
Copy this folder into `Left 4 Dead 2/left4dead2/addons/`.
