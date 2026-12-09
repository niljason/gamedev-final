event_inherited()

max_hp = 50
hp = max_hp

summon_move = {summon: 1}
buff_move = {
	statuses: [
		{
			name: "strength",
			value: 3,
			targets: {enemy: true, all_enemies: true, player: false},
		}
	]
}
moveset = [summon_move]

function summon() {
	// this should be in step
	if(array_length(global.enemy_instances) == 4) {
		moveset[0] = buff_move
	}
	
	// for now unabel to summon demon head --> unsure if unbalance or not
	var _enemy_pool = [enemy_slime, enemy_warrior_puff, enemy_peasant_puff, enemy_polter, enemy_geist]
	array_shuffle_ext(_enemy_pool)
	var _enemy = array_pop(_enemy_pool)
	
}