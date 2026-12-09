if (global.game_state == GAME_STATE.ENEMY_TURN && last_action_turn != global.enemy_turn) {
	moveset[0] = choose_move()
	move_index = 0
}

event_inherited();

