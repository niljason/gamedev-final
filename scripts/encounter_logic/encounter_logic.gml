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

function reward_combat() {
	switch global.combat_reward {
		case ENCOUNTER_REWARD.STANDARD:
			
			break
		case ENCOUNTER_REWARD.ELITE:
		
			break
		case ENCOUNTER_REWARD.BOSS:
		
			break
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
	var _node_level = []
	var _node_temp = []
	var _x = map_node.x
	with(map_node) {
		array_push(_node_level, create_single_node(_x - 450, map_easy_node, _level))
		array_push(_node_level, create_single_node(_x - 250, map_easy_node, _level))
		array_push(_node_level, create_single_node(_x + 20, map_easy_node, _level))
		array_push(_node_level, create_single_node(_x + 300, map_easy_node, _level))
	}
	
	array_copy(_node_temp, 0, _node_level, 0, array_length(_node_level))
	_node_level = []
	with(_node_temp[0]) {
			_node_level = array_concat(_node_level, connect_nodes([
				{node_type: map_easy_node, x_pos: _x - 500}
			], _level))
	}
	
	with(_node_temp[1]) {
			_node_level = array_concat(_node_level, connect_nodes([
				{node_type: map_easy_node, x_pos: _x - 500}
			], _level))
	}
}
	
function connect_single_nodes(_nodes, _level) {
	var _new_nodes = [];
	for (var i = 0; i < array_length(_nodes); i++) {
		var _n = _nodes[i];
		array_push(_new_nodes, create_single_node(_n.x_pos, _n.node_type, _level));
	}
	return _new_nodes;
}

function connect_merged_nodes(_nodes, _level) {
	var _new_nodes = [];
	for (var i = 0; i < array_length(_nodes); i++) {
		var _n = _nodes[i];
		array_push(_new_nodes, create_merged_node(_n.x_pos, _n.node_type, _n.other_node, _level));
	}
	return _new_nodes;
}


function create_merged_node(_x, _node, _other, _level) {
	var _offset = 192
	var _random_y = irandom_range(-32, 32)
	var _inst = instance_create_depth(_x, y - _level * _offset + _random_y, 0, _node)
	array_push(next_node, _inst)
	array_push(_other.next_node, _inst)
	
	var _original_node = id
	with(_inst) {
		array_push(prev_node, _original_node)
		array_push(prev_node, _other)
	}
	
	return _inst
}


function create_single_node(_x, _node, _level) {
	var _offset = 192
	var _random_y = irandom_range(-32, 32)
	var _inst = instance_create_depth(_x, y - _level * _offset + _random_y, 0, _node)
	array_push(next_node, _inst)
	
	var _original_node = id
	with(_inst) {
		array_push(prev_node, _original_node)
	}
	
	return _inst
}
