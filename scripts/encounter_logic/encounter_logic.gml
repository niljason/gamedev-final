function start_combat(_encounter) {
	var _key = struct_get_names(_encounter)
	if(array_length(_key)==0) {
		return	
	}
	
	global.enemy_types = struct_get(_encounter, _key[0]);
	global.game_state = GAME_STATE.START_BATTLE
	
	with(deck_manager) {
		draw = array_create(array_length(global.base_deck));
		array_copy(draw, 0, global.base_deck, 0, array_length(global.base_deck));
		array_shuffle_ext(draw);
	}
	
	if (global.game_state == GAME_STATE.START_BATTLE and 
		array_length(global.enemy_instances) != array_length(global.enemy_types)) {
			
		spawn_enemies();
		enemy_manager.combat_state = true
		global.target_enemy = global.enemy_instances[0];
	}
}

function end_combat() {
	if(global.combat_reward == ENCOUNTER_REWARD.STANDARD) {
		// reward
		global.game_state = GAME_STATE.MAP
		global.target_enemy = undefined
		
		with(deck_manager) {
			for(var i = 0; i<array_length(hand); i++) {
				var _card = hand[i]
				_card.in_hand = false
				_card.x = draw_pile_hud.x
			}
			draw = [];
			hand = [];
			discard = [];
			exhaust = [];
		}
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
		global.combat_reward = ENCOUNTER_REWARD.STANDARD
		return _encounters[irandom(array_length(_encounters)-1)];
	} 
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.HARD) {
		var _encounters = [
			{}
		];
		global.combat_reward = ENCOUNTER_REWARD.STANDARD
		return _encounters[irandom(array_length(_encounters)-1)];
	}
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.ELITE) {
		var _encounters = [
			{}
		];
		global.combat_reward = ENCOUNTER_REWARD.ELITE
		return _encounters[irandom(array_length(_encounters)-1)];
	} 
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.BOSS) {
		var _encounters = [
			{}
		];
		global.combat_reward = ENCOUNTER_REWARD.BOSS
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
