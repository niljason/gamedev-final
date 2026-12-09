event_inherited()

max_hp = 20
hp = max_hp

// 0 - idle; 1 - light; 2 - attack
moveset_state = 0
lit_on_turn = -1

light_move = {light: true}
attack_move = {attack: {damage: 3, hits: 1}}
moveset = [attack_move]

function choose_move() {
	if (lit_on_turn != -1 && global.enemy_turn > lit_on_turn) {
		moveset_state = 2
		return attack_move
	}

	var _all_attacking = true
	with (enemy_cursed_brazier) {
		if (moveset_state <= 1) {
			_all_attacking = false
		}
	}

	if (!_all_attacking && hp < max_hp) {
		moveset_state = 1
		return light_move
	}
	moveset_state = 2
	return attack_move
}

function light_enemies(_value) {
	var _turn = global.enemy_turn
	with (enemy_cursed_brazier) {
		lit_on_turn = _turn
	}
}