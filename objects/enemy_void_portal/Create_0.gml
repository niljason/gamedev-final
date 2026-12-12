event_inherited()

max_hp = 50
hp = max_hp

max_minions = 4

summon_move = {summon: true}
buff_move = {
	statuses: [
		{
			name: "strength",
			value: 3,
			targets: {enemy: true, all_enemies: true, player: false},
		}
	]
}
moveset = [summon_move, buff_move]

function choose_move() {
	if (move_index == 0) {
		if (enemy_count() >= max_minions) {
			move_index = 1
		}
	} else {
		if (enemy_count() < max_minions) {
			move_index = 0
		}
	}
}

function enemy_count() {
	return array_length(global.enemy_instances)
}

function summon(_value) {
	// can't summon demon head for now --> unsure if unbalanced or not
	var _enemy_pool = [enemy_slime, enemy_warrior_puff, enemy_peasant_puff, enemy_polter, enemy_geist]
	spawn_enemy(_enemy_pool[irandom(array_length(_enemy_pool) - 1)])
}