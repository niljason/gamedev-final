// end player turn
// commit actions
if (hp <= 0) {
	state = ENEMY_STATE.DEAD;
}

if (state == ENEMY_STATE.DEAD) {
	if (last_action_turn != global.enemy_turn) {
		global.enemy_actions_remaining -= 1;
	}
	enemy_death(id);
	exit;
}

// Position updates must run in Step so combat actions never wait on Draw.
if (state == ENEMY_STATE.PULLED) {
	move_enemy(pulled_x);
} else if (state == ENEMY_STATE.PUSHED) {
	move_enemy(pushed_x);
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
			shown_damage = enemy_action_damage(id, _value); // shown_damage
			break;
		}
	}
}

if (global.game_state == GAME_STATE.ENEMY_TURN && last_action_turn != global.enemy_turn && enemy_is_next(id)) {
	needs_damage_recalculation = true;
	var _move = moveset[move_index];
	var _actions = struct_get_names(_move);
	array_sort(_actions, true);
	// instantly resolve any pulling/push states before beginning actions
	if (state == ENEMY_STATE.PULLED) {
		x = pulled_x
		move_enemy(pulled_x);
	} else if (state == ENEMY_STATE.PUSHED) {
		x = pushed_x
		move_enemy(pushed_x);
	}
	begin_enemy_action(id, _move, _actions);

	if (object_index != enemy_duelist) {
		if (object_index == enemy_void_portal) {
			// decide move based on conditional
			if (enemy_count() >= max_minions - 1 and _move == summon_move) {
				moveset[0] = buff_move
			} else {
				moveset[0] = summon_move
			}
		} else {
			move_index = (move_index + 1) % array_length(moveset);
		}
	}
	last_action_turn = global.enemy_turn;
}
