// end player turn
// commit actions
if (hp <= 0) {
	state = ENEMY_STATE.DEAD;
}

if (state == ENEMY_STATE.DEAD) {
	global.enemy_actions_remaining -= 1;
	enemy_death(id);
	exit;
}

var _hover = hover();

// only calculate damage when needed and not during every draw gui
if (needs_damage_recalculation) {
	needs_damage_recalculation = false;
	var _next_move = moveset[move_index];
	var _keys = struct_get_names(_next_move);
	array_sort(_keys, true);
	for (var i = 0; i < array_length(_keys); i++) {
		var _key = _keys[i];
		var _value = struct_get(_next_move, _key);
		if (_key == "attack") {
			shown_damage = calculate_damage(_value); // shown_damage
			break;
		}
	}
}

if (_hover && !global.input_locked) {
	if (mouse_check_button_pressed(mb_left)) {
		global.target_enemy = id;
	}
}

if (global.game_state == GAME_STATE.ENEMY_TURN && last_action_turn != global.enemy_turn) {
	needs_damage_recalculation = true;
	var _move = moveset[move_index];
	var _actions = struct_get_names(_move);
	show_debug_message(_actions);
	enemy_turn(_move, _actions);

	move_index = (move_index + 1) % array_length(moveset);
	last_action_turn = global.enemy_turn;
	global.enemy_actions_remaining -= 1;
}
