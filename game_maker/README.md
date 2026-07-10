# GameMaker Integration README

This README explains how to integrate the mission data into a GameMaker Studio 2 project.

Files added
- game_maker/missions/dark_castle_purge.gml
- docs/DARK_CASTLE_PURGE.md

Quick start
1. Import the `dark_castle_purge.gml` script into your project as a Script resource.
2. Implement a `obj_mission_manager` (or reuse your existing mission manager) with code to load mission data:
   - `var mission = mission_dark_castle_purge();`
   - `var waves = mission[? "waves"];`
   - Iterate waves and process spawn entries.
3. Place spawn marker objects in your rooms and name them to match `spawn_points` tokens used in the script (e.g., obj_spawn_outskirts_patrol_1).
4. Create area trigger objects (e.g., obj_trigger_courtyard) that call the mission manager to advance waves when the player enters them.

Example spawn manager pseudo-code
```
// Called when a wave trigger activates
function spawn_wave(wave_map) {
    var spawns = wave_map[? "spawns"];
    var count = ds_list_size(spawns);
    for (var i=0; i<count; i++) {
        var spawn = spawns[| i]; // spawn is a ds_map
        var enemy_type = spawn[? "enemy_type"];
        var enemy_count = spawn[? "count"];
        var spawn_token = spawn[? "spawn_points"];
        // resolve spawn_token to actual coordinates or a list of obj_spawn markers
        // instantiate enemy_count instances of enemy_type at those coordinates
    }
}
```

Notes & next steps
- The mission data uses ds_maps and ds_lists to be idiomatic in GML. If you prefer JSON files, I can export the same data to JSON and provide a loader.
- I can also add example object stubs (GML) for each enemy and the boss with simple AI finite-state machines.

Commit message used: "Add GameMaker mission scripts and docs for Dark Castle Purge"

If you'd like me to commit example enemy objects or a demo room with placeholder sprites, tell me and I will add those files next.
