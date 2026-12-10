if (planned_phase_turn != global.enemy_turn) {
	planned_phase_turn = global.enemy_turn
	moveset[0] = choose_move()
	move_index = 0
	needs_damage_recalculation = true
}

if(global.enemy_turn>3) {
	moveset = [attack_move]
}

event_inherited();

