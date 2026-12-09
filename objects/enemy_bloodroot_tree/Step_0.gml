if(global.game_state == GAME_STATE.PLAYER_TURN && phase_turn != global.enemy_turn) {
	phase_turn = global.enemy_turn
	moveset[0] = random_enemy_move()
	needs_damage_recalculation = true
}

event_inherited();

