event_inherited()

max_hp = 20
hp = max_hp
planned_phase_turn = -1

// 0 - idle; 1 - light; 2 - attack
moveset_state = 0

idle_move = {}
light_move = {mystery: true}
attack_move = {attack: {damage: 3, hits: 3}}
moveset = [{sleeping: true}, {mystery: true}, {attack: {damage: 3, hits: 3}}, {stun: true}]

function choose_move() {
	if (move_index == 0) {
		// keep sleeping
		return
	}
	
	if (move_index == 3) {
		move_index = 1
		return
	}
	
	move_index = 2
}


function light_enemies() {
	var _turn = global.enemy_turn
	with (enemy_cursed_brazier) {
		phase_turn = _turn
	}
}