event_inherited()

max_hp = 40
hp = max_hp

// phase 1 = real
// phase 2 = fake
first_move_done = false

// randomize push and pull
base_move = {
	attack: {damage: 1, hits: 1}
}
	
moveset = [{sleeping: true}]

function random_enemy_move() {
	if(!first_move_done) {
		var _move = moveset[0]
		if (phase) {
			struct_set(_move, "push", irandom(3))
		}
		else {
			struct_set(_move, irandom(1) ? "push" : "pull", irandom(3))
		}
		
		first_move_done = true
		return _move
	}
	
	var _move = variable_clone(base_move)
	var _real_alive = false
	
	with(enemy_bloodroot_tree) {
		if(phase == 1) {
			_real_alive = true
		}
	}
	
	if (_real_alive) {
		struct_set(_move, "statuses", [
			{
				name: "strength",
				value: 1,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		])
	}
	struct_set(_move, irandom(1) ? "push" : "pull", irandom(3))
	
	return _move
}

