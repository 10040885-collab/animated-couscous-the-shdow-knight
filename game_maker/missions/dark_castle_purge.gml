// dark_castle_purge.gml
// GameMaker Studio 2 GML mission data for "The Dark Castle Purge"
// Usage: In your project, include this script resource (as a script) and call
//    var mission = mission_dark_castle_purge();
// `mission` will be a ds_map containing lists/maps for objectives, waves, boss, rewards, and triggers.
// Integrate spawn logic by iterating the waves list and spawning enemy objects by `enemy_type`.
// Note: This is data-only. You need to implement spawn, trigger, and boss-phase systems in your game code.

function mission_dark_castle_purge() {
    // Create root map
    var mission = ds_map_create();
    ds_map_add(mission, "id", "dark_castle_purge");
    ds_map_add(mission, "name", "The Dark Castle Purge");
    ds_map_add(mission, "description", "Sweep the hamlet, clear the wilds, disable portal stones, and destroy the Corrupted Warden in Castle Dark.");

    // Objectives (ds_list of strings)
    var objectives = ds_list_create();
    ds_list_add(objectives, "Clear the hamlet and surrounding wilds of monsters");
    ds_list_add(objectives, "Enter Castle Dark and defeat the Corrupted Warden");
    ds_list_add(objectives, "(Optional) Rescue up to 3 surviving villagers");
    ds_list_add(objectives, "(Optional) Recover the Titan Sigil fragment hidden in a house chest");
    ds_map_add(mission, "objectives", objectives);

    // Spawn waves (ds_list of ds_maps)
    var waves = ds_list_create();

    // Wave: Approach & Ambush
    var w1 = ds_map_create();
    ds_map_add(w1, "id", "approach_ambush");
    ds_map_add(w1, "trigger", "enter_area_outskirts"); // hook your room/area trigger
    var spawns1 = ds_list_create();
    var s;
    s = ds_map_create(); ds_map_add(s, "enemy_type", "mutant_grunt"); ds_map_add(s, "count", 4); ds_map_add(s, "spawn_points", "outskirts_patrol_1"); ds_list_add(spawns1, s);
    s = ds_map_create(); ds_map_add(s, "enemy_type", "ambusher"); ds_map_add(s, "count", 2); ds_map_add(s, "spawn_points", "outskirts_shadows"); ds_list_add(spawns1, s);
    ds_map_add(w1, "spawns", spawns1);
    ds_list_add(waves, w1);

    // Wave: Ruined Houses
    var w2 = ds_map_create();
    ds_map_add(w2, "id", "ruined_houses");
    ds_map_add(w2, "trigger", "enter_hamlet_core");
    var spawns2 = ds_list_create();
    s = ds_map_create(); ds_map_add(s, "enemy_type", "ambusher"); ds_map_add(s, "count", 4); ds_map_add(s, "spawn_points", "house_interior_*" ); ds_list_add(spawns2, s);
    s = ds_map_create(); ds_map_add(s, "enemy_type", "mutant_grunt"); ds_map_add(s, "count", 3); ds_map_add(s, "spawn_points", "street_spawn_1"); ds_list_add(spawns2, s);
    ds_map_add(w2, "spawns", spawns2);
    ds_list_add(waves, w2);

    // Wave: Wilds & Farmsteads (includes mini-boss Pack Alpha)
    var w3 = ds_map_create();
    ds_map_add(w3, "id", "wilds_farmsteads");
    ds_map_add(w3, "trigger", "enter_wilds");
    var spawns3 = ds_list_create();
    s = ds_map_create(); ds_map_add(s, "enemy_type", "deathbeast"); ds_map_add(s, "count", 3); ds_map_add(s, "spawn_points", "fields_spawn_*"); ds_list_add(spawns3, s);
    s = ds_map_create(); ds_map_add(s, "enemy_type", "pack_alpha"); ds_map_add(s, "count", 1); ds_map_add(s, "spawn_points", "pack_alpha_den"); ds_list_add(spawns3, s);
    ds_map_add(w3, "spawns", spawns3);
    ds_list_add(waves, w3);

    // Wave: Gate & Courtyard (portal stone puzzle spawns)
    var w4 = ds_map_create();
    ds_map_add(w4, "id", "courtyard");
    ds_map_add(w4, "trigger", "enter_courtyard");
    var spawns4 = ds_list_create();
    s = ds_map_create(); ds_map_add(s, "enemy_type", "armored_hybrid"); ds_map_add(s, "count", 3); ds_map_add(s, "spawn_points", "courtyard_spawn_*"); ds_list_add(spawns4, s);
    ds_map_add(w4, "spawns", spawns4);
    ds_list_add(waves, w4);

    ds_map_add(mission, "waves", waves);

    // Boss: Corrupted Warden (multi-phase)
    var boss = ds_map_create();
    ds_map_add(boss, "id", "corrupted_warden");
    ds_map_add(boss, "name", "Corrupted Warden");
    ds_map_add(boss, "max_hp", 800);
    ds_map_add(boss, "arena", "castle_inner_keep");

    // Boss phases: ds_list of ds_maps
    var phases = ds_list_create();
    var p;
    // Phase 1: Node (spawn adds, pulses)
    p = ds_map_create();
    ds_map_add(p, "phase_id", 1); ds_map_add(p, "threshold", 0.75); // up to 75% HP
    ds_map_add(p, "behavior", "spawn_waves_and_pulse");
    ds_map_add(p, "notes", "Spawns waves of mutant grunts and emits periodic corruption pulses.");
    ds_list_add(phases, p);
    // Phase 2: Manifest
    p = ds_map_create();
    ds_map_add(p, "phase_id", 2); ds_map_add(p, "threshold", 0.4); // 75%-40%
    ds_map_add(p, "behavior", "manifest_combatant");
    ds_map_add(p, "notes", "Takes form, uses dash, ghost bursts, summons tendrils.");
    ds_list_add(phases, p);
    // Phase 3: Devourer Surge
    p = ds_map_create();
    ds_map_add(p, "phase_id", 3); ds_map_add(p, "threshold", 0.0); // final phase
    ds_map_add(p, "behavior", "devourer_surge");
    ds_map_add(p, "notes", "Enraged: arena corruption expands and two portal caps appear that must be disabled.");
    ds_list_add(phases, p);

    ds_map_add(boss, "phases", phases);

    // Boss mechanics metadata (for scripts to reference)
    var boss_mech = ds_map_create();
    ds_map_add(boss_mech, "corruption_zone_damage", 6); // per second
    ds_map_add(boss_mech, "portal_nodes", 2);
    ds_map_add(boss_mech, "portal_disable_time", 20); // seconds to disable both
    ds_map_add(boss_mech, "stagger_window", 1.0);
    ds_map_add(boss, "mechanics", boss_mech);

    ds_map_add(mission, "boss", boss);

    // Rewards: ds_list of ds_maps
    var rewards = ds_list_create();
    var r = ds_map_create(); ds_map_add(r, "type", "xp"); ds_map_add(r, "amount", 100); ds_list_add(rewards, r);
    r = ds_map_create(); ds_map_add(r, "type", "item"); ds_map_add(r, "id", "warden_shadow_fragment"); ds_map_add(r, "qty", 1); ds_list_add(rewards, r);
    ds_map_add(mission, "rewards", rewards);

    // Optional metadata for integration
    var meta = ds_map_create();
    ds_map_add(meta, "recommended_level", 5);
    ds_map_add(meta, "checkpoint_rooms", "courtyard,before_boss_door");
    ds_map_add(meta, "day_night_variant", true);
    ds_map_add(mission, "meta", meta);

    // Return the mission map
    return mission;
}
