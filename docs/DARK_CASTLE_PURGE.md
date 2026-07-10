# The Dark Castle Purge

This file documents the mission design for "The Dark Castle Purge" and explains how the provided GameMaker script maps to the in-game systems.

Mission summary
- Title: The Dark Castle Purge
- Goal: Clear the hamlet and surrounding wilds of monsters, disable corrupted portal stones, and defeat the Corrupted Warden in Castle Dark.

Included files
- game_maker/missions/dark_castle_purge.gml - GML script function `mission_dark_castle_purge()` that returns a ds_map describing the mission.

How to use the GML data
1. Copy `dark_castle_purge.gml` into your GameMaker project as a Script resource (name it `mission_dark_castle_purge`).
2. Call the function from your mission manager:
   - `var mission = mission_dark_castle_purge();`
   - Access mission fields, e.g., `mission[? "name"]`, `mission[? "waves"]`.
3. Implement a mission runner that iterates the `waves` list and spawns enemies according to each spawn map. Spawns have keys: `enemy_type`, `count`, and `spawn_points` (string tokens you can map to actual coordinates or spawn areas).
4. Implement boss logic: the `boss` map contains `phases` and `mechanics`. Build a boss controller object that watches HP thresholds and switches behaviors.

Integration tips
- Map `spawn_points` tokens (like `outskirts_patrol_1`) to actual coordinates or to object markers placed in rooms (e.g., obj_spawn_outskirts_patrol_1).
- Use room/area triggers named in the `trigger` fields (e.g., `enter_courtyard`) to activate waves.
- The script is data-only. It does not instantiate instances nor free ds_maps; your mission manager should free any created ds_* when the mission completes.

Suggested companion systems to implement
- Spawn Manager: consumes spawn maps and instantiates enemy objects with optional delays.
- Boss Controller: handles phase transitions, spawning adds, portal node creation, and portal disable timers.
- Rescue System: track rescued villager instances and award optional rewards.
- Checkpoint System: restore player HP/energy upon reaching named checkpoints.

If you want, I can also:
- Convert the mission into JSON (for runtime loading) and provide a loader script.
- Create example enemy object stubs (GML scripts) for mutant_grunt, ambusher, deathbeast, armored_hybrid, pack_alpha, and corrupted_warden.
- Produce a full small GameMaker demo room with placeholder sprites and spawn points.

