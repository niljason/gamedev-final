var _shuffling = false
with (base_junk_card) {
	if (shuffling) {
		_shuffling = true
	}
}


if (global.game_state == GAME_STATE.ENEMY_TURN and global.enemy_actions_remaining <= 0 and !_shuffling) {
	with (enemy_base) {
		status_effects.weak = max(0, status_effects.weak - 1)
		status_effects.vulnerable = max(0, status_effects.vulnerable - 1)
	}
	
	with (obj_player) {
		if (weak_at_enemy_turn_start > 0) {
			status_effects.weak = max(0, status_effects.weak - 1)
		}
		if (vulnerable_at_enemy_turn_start > 0) {
			status_effects.vulnerable = max(0, status_effects.vulnerable - 1)
		}
	}
	
	global.game_state = GAME_STATE.START_PLAYER_TURN;
}

if (combat_state) {
	if (array_length(global.enemy_instances) == 0) {
		end_combat();
		combat_state = false;
	}
}
