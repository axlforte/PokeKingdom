event_inherited();
entity_object = obj_player;
current_spawn = 0;
on_spawn = function(_player) {
	current_spawn++;
	log("made player")
}
WORLD = ENTITIES.create_instance(obj_world);
spawn_times = GAME.inputs.getTotalPlayers();