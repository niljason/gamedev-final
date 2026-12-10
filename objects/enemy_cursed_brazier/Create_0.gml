event_inherited()

max_hp = 20
hp = max_hp
planned_phase_turn = -1

// 0 - idle; 1 - light; 2 - attack
moveset_state = 0

idle_move = {idle: true}
light_move = {light: true}
attack_move = {attack: {damage: 3, hits: 3}}
moveset = [idle_move]

function choose_move() {
	if (phase_turn != -1 && global.enemy_turn > phase_turn) {
		moveset_state = 2
		return attack_move
	}

	var _lighting = false
	with (enemy_cursed_brazier) {
		if (id != other.id && moveset_state == 1) {
			_lighting = true
		}
	}
	if (phase_turn != -1 || _lighting) {
		return idle_move
	}

	if (hp < max_hp) {
		moveset_state = 1
		return light_move
	}

	return idle_move
}


function light_enemies(_value) {
	var _turn = global.enemy_turn
	with (enemy_cursed_brazier) {
		phase_turn = _turn
	}
}