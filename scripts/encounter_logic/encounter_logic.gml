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
	
	with (map_node) {
		y = ystart
	}
		
	if(global.combat_reward == ENCOUNTER_REWARD.STANDARD) {
		// reward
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
			// {poltergeist: [enemy_poltergeist]}
		];
		global.combat_reward = ENCOUNTER_REWARD.STANDARD
		return _encounters[irandom(array_length(_encounters)-1)];
	} 
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.HARD) {
		var _encounters = [
			// {bones_and_wizard: [enemy_pile_bones, enemy_pile_bones, enemy_pile_bones, enemy_wizard_puff]},
			{giant_skull: [enemy_giant_skull]},
			// {void_portal: [enemy_void_portal]},
			// randomize spawn too
			// {grove_of_trees: [enemy_fake_tree, enemy_fake_tree, enemy_fake_tree, enemy_suspicious_tree]},
			{hellhound_duo: [enemy_hellhound, enemy_hellhound]},
			{giant_puff: [enemy_giant_puff]}
		];
		global.combat_reward = ENCOUNTER_REWARD.STANDARD
		return _encounters[irandom(array_length(_encounters)-1)];
	}
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.ELITE) {
		var _encounters = [
			{duelist: [enemy_duelist, enemy_cover, enemy_cover, enemy_cover]},
			// {guardians: [enemy_guardian_of_hell_1, enemy_guardian_of_hell_2, enemy_guardian_of_hell_3]},
			// {corrupted_slime: [enemy_corrupted_slime]}
		];
		global.combat_reward = ENCOUNTER_REWARD.ELITE
		return _encounters[irandom(array_length(_encounters)-1)];
	} 
	else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.BOSS) {
		var _encounters = [
			{boss_1: [enemy_boss_placeholder]}, 
		];
		global.combat_reward = ENCOUNTER_REWARD.BOSS
		return _encounters[irandom(array_length(_encounters)-1)];
	} 
	else {
		return {};
	}
}

function build_map() {
	var _x = 950

	// rules im deciding on; subject to change
	// 3-5 nodes a level
	// <=2 merge and <=1 split a level
	
	// update all node difficult later

	// Level 1 - 4 nodes
	var _l1 = []
	array_push(_l1, create_root_node(_x - 450, map_root_node))
	array_push(_l1, create_root_node(_x - 200, map_root_node))
	array_push(_l1, create_root_node(_x + 150, map_root_node))
	array_push(_l1, create_root_node(_x + 400, map_root_node))

	// Level 2 - 5 nodes
	var _l2 = []
	with (_l1[0]) {
		_l2 = array_concat(_l2, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x - 550 },
			{ node_type: map_easy_node, x_pos: _x - 300 }
		]))
	}
	with (_l1[1]) {
		_l2 = array_concat(_l2, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x - 100 }
		]))
	}
	with (_l1[2]) {
		_l2 = array_concat(_l2, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x + 100 }
		]))
	}
	with (_l1[3]) {
		_l2 = array_concat(_l2, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x + 400 }
		]))
	}

	// Level 3 - 4 nodes
	var _l3 = []
	with (_l2[0]) {
		_l3 = array_concat(_l3, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x - 500 }
		]))
	}
	with (_l2[1]) {
		_l3 = array_concat(_l3, connect_merged_nodes([
			{ node_type: map_easy_node, x_pos: _x - 160, other_node: _l2[2]}
		]))
	}
	with (_l2[3]) {
		_l3 = array_concat(_l3, connect_merged_nodes([
			{ node_type: map_easy_node, x_pos: _x + 170, other_node: _l2[2]}
		]))
	}
	with (_l2[4]) {
		_l3 = array_concat(_l3, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x + 380 }
		]))
	}
	
	// level 4 - 4 nodes
	var _l4 = []
	with (_l3[0]) {
		_l4 = array_concat(_l4, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x - 500 }
		]))
	}
	with (_l3[1]) {
		_l4 = array_concat(_l4, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x - 160 }
		]))
	}
	with (_l3[2]) {
		_l4 = array_concat(_l4, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x + 170 }
		]))
	}
	with (_l3[3]) {
		_l4 = array_concat(_l4, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x + 380 }
		]))
	}
	
	// level 5 - 4 nodes
	var _l5 = []
	with (_l4[0]) {
		_l5 = array_concat(_l4, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x - 350 }
		]))
	}
	with (_l4[1]) {
		_l5 = array_concat(_l4, connect_merged_nodes([
			{ node_type: map_easy_node, x_pos: _x - 160, other_node: _l4[2] }
		]))
	}
	with (_l4[2]) {
		_l5 = array_concat(_l4, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x + 250 }
		]))
	}
	with (_l4[3]) {
		_l5 = array_concat(_l4, connect_single_nodes([
			{ node_type: map_easy_node, x_pos: _x + 450 }
		]))
	}
}
	
function connect_single_nodes(_nodes) {
	var _new_nodes = [];
	for (var i = 0; i < array_length(_nodes); i++) {
		var _n = _nodes[i];
		array_push(_new_nodes, create_single_node(_n.x_pos, _n.node_type));
	}
	return _new_nodes;
}

function connect_merged_nodes(_nodes) {
	var _new_nodes = [];
	for (var i = 0; i < array_length(_nodes); i++) {
		var _n = _nodes[i];
		array_push(_new_nodes, create_merged_node(_n.x_pos, _n.node_type, _n.other_node));
	}
	return _new_nodes;
}

function create_merged_node(_x, _node, _other) {
	var _offset = 192
	var _random_y = irandom_range(-32, 32)
	var _random_x = irandom_range(-32, 32)
	var _inst = instance_create_depth(_x + _random_x, y + _offset + _random_y, 1, _node)
	array_push(next_node, _inst)
	array_push(_other.next_node, _inst)

	var _original_node = id
	with(_inst) {
		array_push(prev_node, _original_node)
		array_push(prev_node, _other)
	}
	
	return _inst
}


function create_single_node(_x, _node,) {
	var _offset = 192
	var _random_y = irandom_range(-32, 32)
	var _random_x = irandom_range(-32, 32)
	var _inst = instance_create_depth(_x + _random_x, y + _offset + _random_y, 1, _node)
	array_push(next_node, _inst)
	
	var _original_node = id
	with(_inst) {
		array_push(prev_node, _original_node)
	}
	
	return _inst
}

function create_root_node(_x, _obj) {
	var _random_x = irandom_range(-50, 50)
	return instance_create_depth(_x + _random_x, 100, 1, _obj)
}

function scroll_map() {
	if (mouse_wheel_down()) {
		scroll_vel += scroll_accel
	}

	if (mouse_wheel_up()) {
		scroll_vel -= scroll_accel
	}

	if (scroll_vel != 0) {
		var _root_y = map_root_node.y
		var _move = clamp(_root_y + scroll_vel, scroll_min_y, scroll_max_y) - _root_y

		with (map_node) {
			y += _move
		}

		if (_move == 0) {
			scroll_vel = 0
		}

		scroll_vel *= scroll_fric
		if (abs(scroll_vel) < 0.1) {
			scroll_vel = 0
		}
	}
}