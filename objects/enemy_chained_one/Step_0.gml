if (instance_number(enemy_soul_base) == 0 and remove_absorb) {
	remove_absorb = false
	array_pop(moveset)
}

if (hp <= 0 and phase == 0) {
	reset_enemy_status()
	
	with(enemy_soul_base) {
		hp = 0	
	}
	
	phase = 1
	state = ENEMY_STATE.IDLE
	moveset = second_phase_moveset
	move_index = 0 
	
	if (buff_1) {
		status_effects.strength += 5
	}

	if (buff_2) {
		status_effects.sunder = 1
		array_push(moveset, injured_soul_move)
	} 

	max_hp = buff_3 ? second_phase_hp : floor(second_phase_hp / 2)
	hp = max_hp
	needs_damage_recalculation = true
	print("here")
	exit
}

event_inherited();

