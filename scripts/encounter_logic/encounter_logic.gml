function start_combat(_encounter) {
	var _key = struct_get_names(_encounter)
	if(array_length(_key)==0) {
		return	
	}
	
	global.enemy_types = struct_get(_encounter, _key[0]);
	global.game_state = GAME_STATE.START_BATTLE
	
	with(deck_manager) {
		var _deckx = draw_pile_hud.x;

		for (var i = 0; i < 5; i++) {
			var _strike = instance_create_depth(_deckx, -200, 0, a_strike);
			array_push(global.base_deck, _strike);

			var _block = instance_create_depth(_deckx, -200, 0, a_block);
			array_push(global.base_deck, _block);

			var _draw = instance_create_depth(_deckx, -200, 0, a_draw_test);
			array_push(global.base_deck, _draw);

			var pull = instance_create_depth(_deckx, -200, 0, a_pull_test);
			array_push(global.base_deck, pull);
			var push = instance_create_depth(_deckx, -200, 0, a_push_test);
			array_push(global.base_deck, push);
		}

		draw = array_create(array_length(global.base_deck));
		array_copy(draw, 0, global.base_deck, 0, array_length(global.base_deck));
		array_shuffle_ext(draw);
	}
	
	if (global.game_state == GAME_STATE.START_BATTLE and 
		array_length(global.enemy_instances) != array_length(global.enemy_types)) {
			
		spawn_enemies();
		global.target_enemy = global.enemy_instances[0];
	}
}

function random_encounter(_id) {
	 if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.EASY) {
		var _encounters = [
			{slime_triplets: [enemy_slime, enemy_slime, enemy_slime]},
			{two_puffs: [enemy_warrior_puff, enemy_wizard_puff]},
			{demon_below: [enemy_demonic_projection]},
			{poltergeist: [enemy_poltergeist]}
		];
		global.combat_reward = 0
		return _encounters[irandom(array_length(_encounters)-1)];
	} 
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.HARD) {
		var _encounters = [
			{}
		];
		global.combat_reward = 0
		return _encounters[irandom(array_length(_encounters)-1)];
	}
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.ELITE) {
		var _encounters = [
			{}
		];
		global.combat_reward = 1
		return _encounters[irandom(array_length(_encounters)-1)];
	} 
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.BOSS) {
		var _encounters = [
			{}
		];
		global.combat_reward = 2
		return _encounters[irandom(array_length(_encounters)-1)];
	} 
	else {
		return {};
	}
}


function build_map() {
	var _level = 1
	var _offset = 128
	with(map_node) {
		create_node(x - 100, map_easy_node)
		create_node(x + 100, map_easy_node)
	}
}


function create_node(_x, _node) {
	var _level = 1
	var _offset = 128
	var _inst = instance_create_depth(_x, y - _level * _offset, 0, _node)
	array_push(next_node, _inst)
	
	var _original_node = id
	with(_inst) {
		array_push(prev_node, _original_node)
	}
}
