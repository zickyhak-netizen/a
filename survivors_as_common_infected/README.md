# Survivors as Common Infected

A Left 4 Dead 2 co-op mutation that changes survivor player models to built-in common infected models. Players remain on the survivor team.

## Build and install

This is a source folder in the repository, not a ready-to-install VPK.

1. Download the `survivors_as_common_infected` folder.
2. Keep its internal structure exactly as-is: `addoninfo.txt`, `modes/`, and `scripts/vscripts/`.
3. Use the Left 4 Dead 2 Authoring Tools' `vpk.exe`: drag the `survivors_as_common_infected` folder onto `vpk.exe`. It should create `survivors_as_common_infected.vpk`.
4. Put that VPK in `Left 4 Dead 2/left4dead2/addons/`.
5. Launch the game and choose **Survivors as Common Infected** from the mutation list. You can also test from the console with `map c1m1_hotel survivors_as_common_infected`.

## What it changes

- Assigns four built-in common infected models to survivor players based on their user IDs.
- Does not change teams, weapons, health, items, or objectives.

## Compatibility note

Common infected have a different skeleton and animation set from survivors. Even if the model swap works, survivor animations may look distorted. This source has not been runtime-tested in-game.
