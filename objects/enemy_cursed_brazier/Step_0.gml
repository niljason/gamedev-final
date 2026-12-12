if (global.game_state != GAME_STATE.ENEMY_TURN and move_index == 0 and hp < max_hp)  {
	move_index = 3
}

event_inherited();

