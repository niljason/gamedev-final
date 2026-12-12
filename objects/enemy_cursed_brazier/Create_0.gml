event_inherited()

max_hp = 20
hp = max_hp
being_lit = false

moveset = [{sleeping: true}, {mystery: true}, {attack: {damage: 3, hits: 3}}, {stun: true}]

function choose_move() {
	if (being_lit) { // lit by other brazier
		move_index = 2
		return
	}
	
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
	// set move index for enemies that already went
	// set being lit for enemies that come after
	var _before = true;
	for (var i = 0; i < array_length(global.enemy_instances); i++) {
		var _enemy = global.enemy_instances[i]
		if (_enemy.object_index != enemy_cursed_brazier) {
			continue;
		}
		if (_enemy.id == id) {
			_before = false
		} else if (_before) {
			_enemy.move_index = 2
			_enemy.needs_damage_recalculation = true
		} else {
			_enemy.being_lit = true
		}
	}
}