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
move_order = [summon_move, buff_move]
moveset = [summon_move]

function enemy_count() {
	return array_length(global.enemy_instances)
}

function summon(_value) {
	// can't summon demon head for now --> unsure if unbalanced or not
	var _enemy_pool = [enemy_slime, enemy_warrior_puff, enemy_peasant_puff, enemy_polter, enemy_geist]
	var _type = _enemy_pool[irandom(array_length(_enemy_pool) - 1)]
	var _front_x = room_width / 2 + 200

	var _inst = instance_create_depth(_front_x, y, 0, _type)
	_inst.last_action_turn = global.enemy_turn

	array_insert(global.enemy_instances, 0, _inst)
	array_insert(global.enemy_types, 0, _type)

	for (var i = 1; i < array_length(global.enemy_instances); i++) {
		with (global.enemy_instances[i]) {
			state = ENEMY_STATE.PUSHED
			pushed_x = _front_x + i * 128
		}
	}
}