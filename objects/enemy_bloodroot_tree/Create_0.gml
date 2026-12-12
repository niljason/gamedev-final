event_inherited()

max_hp = 40
hp = max_hp
real_one = false

// randomize push and pull
base_move = {
	attack: {damage: 1, hits: 1}
}

moveset = [{sleeping: true},
	{attack: {damage: 1, hits: 1}},
	{attack: {damage: 1, hits: 1}, 
	statuses: [
			{
				name: "strength",
				value: 1,
				targets: {enemy: true, all_enemies: false, player: false},
			}
]}]

function choose_move() {
	var _real_tree_alive = false
	with (enemy_bloodroot_tree) {
		if (real_one) {
			_real_tree_alive = true
		}
	}
	if (_real_tree_alive) {
		move_index = 2
	} else {
		move_index = 1
	}
}

