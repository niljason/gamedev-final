function start_combat(_encounter) {
	var _key = struct_get_names(_encounter);
	if (array_length(_key) == 0) {
		return;
	}

	global.enemy_types = struct_get(_encounter, _key[0]);
	global.game_state = GAME_STATE.START_BATTLE;

	if (
		global.game_state == GAME_STATE.START_BATTLE
		&& array_length(global.enemy_instances) != array_length(global.enemy_types)
	) {
		spawn_enemies();
		enemy_manager.combat_state = true;
		global.target_enemy = global.enemy_instances[0];
	}
}

function end_combat() {
	global.game_state = GAME_STATE.END_BATTLE;
	global.target_enemy = undefined;
	
	with (base_card) {
		if (temporary) {
			instance_destroy();
		}
	}

	with (deck_manager) {
		for (var i = 0; i < array_length(hand); i++) {
			var _card = hand[i];
			_card.in_hand = false;
			_card.x = draw_pile_hud.x;
		}
		draw = [];
		hand = [];
		discard = [];
		exhaust = [];
		reward_state = REWARD_STATE.CARD1;
	}

	reset_status();

	with (map_node) {
		y = ystart;
	}
}

function reward_combat() {
	var _standard_odds = [60, 30, 10];
	var _elite_odds = [40, 40, 20];

	switch (global.combat_reward) {
		case ENCOUNTER_REWARD.STANDARD:
			return reward_selection(_standard_odds);
		case ENCOUNTER_REWARD.ELITE:
			return reward_selection(_elite_odds);
		case ENCOUNTER_REWARD.BOSS:
			print("end game");
			return [];
		default:
			print("ERROR IN COMBAT REWARD");
			return [];
	}
}

function add_card(_card) {
	array_push(global.base_deck, _card);
}

// originally selects 3 unique cards, too buggy though
function reward_selection(_odds) {
	var _rarities = [CARD_RARITY.COMMON, CARD_RARITY.UNCOMMON, CARD_RARITY.RARE];
	var _selection = [];
	while (array_length(_selection) < 3) {
		var _card = generate_card(_rarities[weighted_choose(_odds)]);
		if (!array_contains(_selection, _card)) {
			array_push(_selection, _card);
		}
	}

	return _selection;
}

function generate_card(_rarity) {
	var _pool = get_rarity_pool(_rarity);

	if (array_length(_pool) == 0) {
		return undefined;
	}

	return _pool[irandom(array_length(_pool) - 1)];
}

function get_rarity_pool(_rarity) {
	switch (_rarity) {
		case CARD_RARITY.COMMON:
			return global.common;
		case CARD_RARITY.UNCOMMON:
			return global.uncommon;
		case CARD_RARITY.RARE:
			return global.rare;
		default:
			print("ERROR IN GET RARITY: " + string(_rarity));
			return [];
	}
}

function random_encounter(_id) {
	if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.EVENT) {
		return irandom_range(1, ENCOUNTER_EVENT.COUNT - 1);
	} else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.EASY) {
		var _encounters = [
			{slime_triplets: [enemy_slime, enemy_slime, enemy_slime]},
			{two_puffs: [enemy_warrior_puff, enemy_peasant_puff, enemy_wizard_puff]},
			{demon_below: [enemy_demonic_projection]},
			{poltergeist: [enemy_polter, enemy_geist]}
		];
		global.combat_reward = ENCOUNTER_REWARD.STANDARD;
		return _encounters[irandom(array_length(_encounters) - 1)];
	} else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.HARD) {
		var _encounters = [
			// {bones_and_wizard: [enemy_pile_bones, enemy_pile_bones, enemy_pile_bones, enemy_wizard_puff]},
			{giant_skull: [enemy_giant_skull]},
			// {void_portal: [enemy_void_portal]},
			// randomize spawn too
			// {grove_of_trees: [enemy_fake_tree, enemy_fake_tree, enemy_fake_tree, enemy_suspicious_tree]},
			{hellhound_duo: [enemy_hellhound, enemy_hellhound]},
			{giant_puff: [enemy_giant_puff]}
		];
		global.combat_reward = ENCOUNTER_REWARD.STANDARD;
		return _encounters[irandom(array_length(_encounters) - 1)];
	} else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.ELITE) {
		var _encounters = [
			{duelist: [enemy_duelist, enemy_cover, enemy_cover, enemy_cover]}
			// {guardians: [enemy_guardian_of_hell_1, enemy_guardian_of_hell_2, enemy_guardian_of_hell_3]},
			// {corrupted_slime: [enemy_corrupted_slime]}
		];
		global.combat_reward = ENCOUNTER_REWARD.ELITE;
		return _encounters[irandom(array_length(_encounters) - 1)];
	} else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.BOSS) {
		var _encounters = [{boss_1: [enemy_boss_placeholder]}];
		global.combat_reward = ENCOUNTER_REWARD.BOSS;
		return _encounters[irandom(array_length(_encounters) - 1)];
	} else {
		return {};
	}
}

function build_map() {
	// setup a 8 block grid
	var _x = [400, 550, 700, 850, 1000, 1150, 1300, 1450];

	// rules im deciding on; subject to change
	// 3-5 nodes a level
	// <=2 merge and <=1 split a level

	// update all node difficult later

	// Level 1 - 4 nodes
	var _l1 = [];
	array_push(_l1, create_root_node(_x[1], map_root_node));
	array_push(_l1, create_root_node(_x[3], map_root_node));
	array_push(_l1, create_root_node(_x[4], map_root_node));
	array_push(_l1, create_root_node(_x[6], map_root_node));

	// Level 2 - 5 nodes
	var _l2 = [];
	with (_l1[0]) {
		_l2 = array_concat(
			_l2,
			connect_single_nodes(
				[
					{node_type: map_easy_node, x_pos: _x[0]},
					{node_type: map_easy_node, x_pos: _x[1]}
				]
			)
		);
	}
	with (_l1[1]) {
		_l2 = array_concat(
			_l2,
			connect_single_nodes([{node_type: map_easy_node, x_pos: _x[3]}])
		);
	}
	with (_l1[2]) {
		_l2 = array_concat(
			_l2,
			connect_single_nodes([{node_type: map_easy_node, x_pos: _x[4]}])
		);
	}
	with (_l1[3]) {
		_l2 = array_concat(
			_l2,
			connect_single_nodes([{node_type: map_easy_node, x_pos: _x[6]}])
		);
	}

	// Level 3 - 4 nodes
	var _l3 = [];
	with (_l2[0]) {
		_l3 = array_concat(
			_l3,
			connect_single_nodes([{node_type: map_easy_node, x_pos: _x[0]}])
		);
	}
	with (_l2[1]) {
		_l3 = array_concat(
			_l3,
			connect_merged_nodes(
				[{node_type: map_easy_node, x_pos: _x[1], other_node: _l2[2]}]
			)
		);
	}
	with (_l2[3]) {
		_l3 = array_concat(
			_l3,
			connect_merged_nodes(
				[{node_type: map_easy_node, x_pos: _x[4], other_node: _l2[2]}]
			)
		);
	}
	with (_l2[4]) {
		_l3 = array_concat(
			_l3,
			connect_single_nodes([{node_type: map_easy_node, x_pos: _x[5]}])
		);
	}

	// level 4 - 4 nodes
	var _l4 = [];
	with (_l3[0]) {
		_l4 = array_concat(
			_l4,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[0]}])
		);
	}
	with (_l3[1]) {
		_l4 = array_concat(
			_l4,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[2]}])
		);
	}
	with (_l3[2]) {
		_l4 = array_concat(
			_l4,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[4]}])
		);
	}
	with (_l3[3]) {
		_l4 = array_concat(
			_l4,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[5]}])
		);
	}

	// level 5 - 4 nodes
	var _l5 = [];
	with (_l4[0]) {
		_l5 = array_concat(
			_l5,
			connect_single_nodes([{node_type: map_elite_node, x_pos: _x[1]}])
		);
	}
	with (_l4[1]) {
		_l5 = array_concat(
			_l5,
			connect_merged_nodes(
				[{node_type: map_elite_node, x_pos: _x[2], other_node: _l4[2]}]
			)
		);
	}
	with (_l4[2]) {
		_l5 = array_concat(
			_l5,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[4]}])
		);
	}
	with (_l4[3]) {
		_l5 = array_concat(
			_l5,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[6]}])
		);
	}

	// level 6 - 5 nodes
	var _l6 = [];
	with (_l5[0]) {
		_l6 = array_concat(
			_l6,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[0]}])
		);
	}
	with (_l5[1]) {
		_l6 = array_concat(
			_l6,
			connect_single_nodes(
				[
					{node_type: map_hard_node, x_pos: _x[1]},
					{node_type: map_elite_node, x_pos: _x[2]}
				]
			)
		);
	}
	with (_l5[2]) {
		_l6 = array_concat(
			_l6,
			connect_merged_nodes(
				[{node_type: map_elite_node, x_pos: _x[4], other_node: _l5[3]}]
			)
		);
	}
	with (_l5[3]) {
		_l6 = array_concat(
			_l6,
			connect_single_nodes([{node_type: map_elite_node, x_pos: _x[7]}])
		);
	}

	// level 7 - 5 nodes
	var _l7 = [];
	with (_l6[0]) {
		_l7 = array_concat(
			_l7,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[1]}])
		);
	}
	with (_l6[1]) {
		_l7 = array_concat(
			_l7,
			connect_merged_nodes(
				[{node_type: map_hard_node, x_pos: _x[2], other_node: _l6[2]}]
			)
		);
	}
	with (_l6[2]) {
		_l7 = array_concat(
			_l7,
			connect_single_nodes([{node_type: map_elite_node, x_pos: _x[3]}])
		);
	}
	with (_l6[3]) {
		_l7 = array_concat(
			_l7,
			connect_single_nodes([{node_type: map_hard_node, x_pos: _x[5]}])
		);
	}
	with (_l6[4]) {
		_l7 = array_concat(
			_l7,
			connect_single_nodes([{node_type: map_elite_node, x_pos: _x[7]}])
		);
	}

	// all campfires
	// level 8 - 4 nodes
	var _l8 = [];
	with (_l7[0]) {
		_l8 = array_concat(
			_l8,
			connect_merged_nodes(
				[{node_type: map_campfire_node, x_pos: _x[2], other_node: _l7[1]}]
			)
		);
	}
	with (_l7[2]) {
		_l8 = array_concat(
			_l8,
			connect_single_nodes(
				[
					{node_type: map_campfire_node, x_pos: _x[3]},
					{node_type: map_campfire_node, x_pos: _x[4]}
				]
			)
		);
	}
	with (_l7[3]) {
		_l8 = array_concat(
			_l8,
			connect_merged_nodes(
				[{node_type: map_campfire_node, x_pos: _x[6], other_node: _l7[4]}]
			)
		);
	}

	merga_all(_x[4], _l8);
}

function connect_single_nodes(_node) {
	var _new_nodes = [];
	for (var i = 0; i < array_length(_node); i++) {
		var _n = _node[i];
		array_push(_new_nodes, create_single_node(_n.x_pos, _n.node_type));
	}
	return _new_nodes;
}

function connect_merged_nodes(_node) {
	var _new_nodes = [];
	for (var i = 0; i < array_length(_node); i++) {
		var _n = _node[i];
		array_push(_new_nodes, create_merged_node(_n.x_pos, _n.node_type, _n.other_node));
	}
	return _new_nodes;
}

function merga_all(_x, _nodes) {
	var _offset = 192;
	var _y = _nodes[0].y;
	var _boss = instance_create_depth(_x, _y + _offset, 1, map_boss_node);
	_boss.prev_node = _nodes;

	for (var i = 0; i < array_length(_nodes); i++) {
		with (_nodes[i]) {
			array_push(next_node, _boss);
		}
	}
}

function create_merged_node(_x, _node, _other) {
	var _offset = 192;
	var _random_y = irandom_range(-16, 16);
	var _random_x = irandom_range(-16, 16);
	var _inst = instance_create_depth(_x + _random_x, y + _offset + _random_y, 1, _node);
	array_push(next_node, _inst);
	array_push(_other.next_node, _inst);

	var _original_node = id;
	with (_inst) {
		array_push(prev_node, _original_node);
		array_push(prev_node, _other);
	}

	return _inst;
}

function create_single_node(_x, _node) {
	var _offset = 192;
	var _random_y = irandom_range(-16, 16);
	var _random_x = irandom_range(-16, 16);
	var _inst = instance_create_depth(_x + _random_x, y + _offset + _random_y, 1, _node);
	array_push(next_node, _inst);

	var _original_node = id;
	with (_inst) {
		array_push(prev_node, _original_node);
	}

	return _inst;
}

function create_root_node(_x, _obj) {
	var _random_x = irandom_range(-32, 32);
	return instance_create_depth(_x + _random_x, 100, 1, _obj);
}

function scroll_map() {
	if (mouse_wheel_down()) {
		scroll_vel -= scroll_accel * 3;
	}

	if (mouse_wheel_up()) {
		scroll_vel += scroll_accel * 3;
	}

	if (scroll_vel != 0) {
		var _root_y = map_root_node.y;
		var _move = clamp(_root_y + scroll_vel, scroll_min_y, scroll_max_y) - _root_y;

		with (map_node) {
			y += _move;
		}

		with (map) {
			y += _move;
		}

		if (_move == 0) {
			scroll_vel = 0;
		}

		scroll_vel *= scroll_fric;
		if (abs(scroll_vel) < 0.1) {
			scroll_vel = 0;
		}
	}
}

function visitable() {
	if (is_undefined(global.current_encounter)) {
		can_visit = false;
		if (object_get_name(object_index) == "map_root_node") {
			can_visit = true;
		}
		return;
	}

	if (!array_contains(global.current_encounter.next_node, id)) {
		can_visit = false;
		return;
	}

	can_visit = true;
}
