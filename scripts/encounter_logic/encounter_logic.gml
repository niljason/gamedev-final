function start_combat(_encounter) {
	var _key = struct_get_names(_encounter);
	if (array_length(_key) == 0) {
		return;
	}

	global.enemy_types = struct_get(_encounter, _key[0]);
	global.power_effects = {};
	global.game_state = GAME_STATE.START_BATTLE;

	if (
		global.game_state == GAME_STATE.START_BATTLE
		&& array_length(global.enemy_instances) != array_length(global.enemy_types)
	) {
		spawn_enemies();
		enemy_manager.combat_state = true;
	}
}

function end_combat() {
	global.power_effects = {};
	global.game_state = GAME_STATE.END_BATTLE;
	global.target_enemy = undefined;
	deck_manager.destroy_cards()
	deck_manager.reward_state = REWARD_STATE.REWARD_1;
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
		case ENCOUNTER_REWARD.ELITE_EVENT:
			// pain event returns no cards --> here for formality
			return []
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
		while(true) {
			var _event = irandom_range(1, ENCOUNTER_EVENT.COUNT - 1)
			if(_event == ENCOUNTER_EVENT.PAIN and array_length(global.trinket_pool)<2) {
				continue
			}
			return _event
		}
	} else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.EASY) {
		global.combat_reward = ENCOUNTER_REWARD.STANDARD;
		return array_pop(global.easy_encounter)
	} else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.HARD) {
		global.combat_reward = ENCOUNTER_REWARD.STANDARD;
		return array_pop(global.hard_encounter)
	} else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.ELITE) {
		global.combat_reward = ENCOUNTER_REWARD.ELITE;
		return array_pop(global.elite_encounter)
	} else if (_id.encounter_difficulty == ENCOUNTER_DIFFICULTY.BOSS) {
		global.combat_reward = ENCOUNTER_REWARD.BOSS;
		return {boss: [enemy_chained_one]}
	} else {
		return {}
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
	array_push(_l1, create_root_node(_x[1], map_test_node));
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
	
	// level 9 - 5 nodes
	var _l9 = [];
	with (_l8[0]) {
		_l9 = array_concat(
			_l9,
			connect_single_nodes(
				[
					{node_type: map_campfire_node, x_pos: _x[1]}
				]
			)
		);
	}
	with (_l8[1]) {
		_l9 = array_concat(
			_l9,
			connect_single_nodes(
				[
					{node_type: map_campfire_node, x_pos: _x[2]}
				]
			)
		);
	}
	with (_l8[2]) {
		_l9 = array_concat(
			_l9,
			connect_single_nodes(
				[
					{node_type: map_campfire_node, x_pos: _x[3]}
				]
			)
		);
	}
	with (_l8[3]) {
		_l9 = array_concat(
			_l9,
			connect_single_nodes(
				[
					{node_type: map_campfire_node, x_pos: _x[4]},
					{node_type: map_campfire_node, x_pos: _x[6]}
				]
			)
		);
	}
	
	// level 10 - 4 nodes
	var _l10 = [];
	with (_l9[0]) {
		_l10 = array_concat(
			_l10,
			connect_merged_nodes(
				[{node_type: map_campfire_node, x_pos: _x[1], other_node: _l9[1]}]
			)
		);
	}
	with (_l9[2]) {
		_l10 = array_concat(
			_l10,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[2]}]
			)
		);
	}
	with (_l9[3]) {
		_l10 = array_concat(
			_l10,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[3]}]
			)
		);
	}
	with (_l9[4]) {
		_l10 = array_concat(
			_l10,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[7]}]
			)
		);
	}
	
	// level 11 - 4 nodes
	var _l11 = [];
	with (_l10[0]) {
		_l11 = array_concat(
			_l11,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[2]}]
			)
		);
	}
	with (_l10[1]) {
		_l11 = array_concat(
			_l11,
			connect_merged_nodes(
				[{node_type: map_campfire_node, x_pos: _x[3], other_node: _l10[2]}]
			)
		);
	}
	with (_l10[2]) {
		_l11 = array_concat(
			_l11,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[5]}]
			)
		);
	}
	with (_l10[3]) {
		_l11 = array_concat(
			_l11,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[6]}]
			)
		);
	}
	
	// level 12 - 4 nodes
	var _l12 = [];
	with (_l11[0]) {
		_l12 = array_concat(
			_l12,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[1]}]
			)
		);
	}
	with (_l11[1]) {
		_l12 = array_concat(
			_l12,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[3]}]
			)
		);
	}
	with (_l11[2]) {
		_l12 = array_concat(
			_l12,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[5]}]
			)
		);
	}
	with (_l11[3]) {
		_l12 = array_concat(
			_l12,
			connect_merged_nodes(
				[{node_type: map_campfire_node, x_pos: _x[6], other_node: _l11[2]}]
			)
		);
	}
	
	// level 13 - 5 nodes
	var _l13 = [];
	with (_l12[0]) {
		_l13 = array_concat(
			_l13,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[1]}]
			)
		);
	}
	with (_l12[1]) {
		_l13 = array_concat(
			_l13,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[2]}]
			)
		);
		_l13 = array_concat(
			_l13,
			connect_merged_nodes(
				[{node_type: map_campfire_node, x_pos: _x[4], other_node: _l12[2]}]
			)
		);
	}
	with (_l12[3]) {
		_l13 = array_concat(
			_l13,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[7]}]
			)
		);
	}
	
	// level 14 - 4 nodes
	var _l14 = [];
	with (_l13[0]) {
		_l14 = array_concat(
			_l14,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[1]}]
			)
		);
	}
	with (_l13[1]) {
		_l14 = array_concat(
			_l14,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[3]}]
			)
		);
	}
	with (_l13[2]) {
		_l14 = array_concat(
			_l14,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[5]}]
			)
		);
	}
	with (_l13[3]) {
		_l14 = array_concat(
			_l14,
			connect_single_nodes(
				[{node_type: map_campfire_node, x_pos: _x[6]}]
			)
		);
	}
	
	merga_all(_x[4], _l14);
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
	var _random_y = irandom_range(-32, 32);
	var _random_x = irandom_range(-32, 32);
	var _inst = instance_create_depth(_x + _random_x, next_level_y(y) + _random_y, 1, _node);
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
	var _random_y = irandom_range(-32, 32);
	var _random_x = irandom_range(-32, 32);
	var _inst = instance_create_depth(_x + _random_x, next_level_y(y) + _random_y, 1, _node);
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

function next_level_y(_y) {
	var _offset = 192
	var _root_y = map_root_node.y
	var _level = round((_y - _root_y) / _offset)
	return _root_y + (_level + 1) * _offset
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
