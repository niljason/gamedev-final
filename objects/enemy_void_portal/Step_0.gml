if (enemy_count() >= max_minions) {
	moveset[0] = buff_move
} else {
	moveset[0] = summon_move
}
event_inherited()