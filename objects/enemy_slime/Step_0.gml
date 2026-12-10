if (spawned && moveset != spawn_move) {
	moveset = spawn_move
	move_index = 0
	needs_damage_recalculation = true
}


event_inherited();

