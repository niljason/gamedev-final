if (global.game_state == GAME_STATE.ENEMY_TURN && global.enemy_actions_remaining <= 0) {
	with (enemy_base) {
		status_effects.block = 0;
		status_effects.weak = max(0, status_effects.weak - 1);
	}
	global.game_state = GAME_STATE.START_PLAYER_TURN;
}

if (combat_state) {
	if (array_length(global.enemy_instances) == 0) {
		end_combat();
		combat_state = false;
	}
}
