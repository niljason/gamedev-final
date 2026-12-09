if (enemy_count() >= max_minions) {
	moveset[0] = buff_move
} else {
	moveset[0] = move_order[(global.enemy_turn+1)%2]
}

event_inherited()


