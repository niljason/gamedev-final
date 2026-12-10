event_inherited();

max_hp = 333;
hp = max_hp

second_phase_hp = 666
buff_1 = false
buff_2 = false
buff_3 = false

moveset = [
	{attack: {damage: 10, hits: 2}},
	{block_souls: 20},
	{
		statuses: [
			{
				name: "siphon",
				value: 3,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		],
	},
	{absorb: true}
];

second_phase_moveset = [

]

function give_souls_block(_value) {
	with(enemy_soul_base) {
		status_effects.block += _value
	}
}

function absorb_soul() {
	for(var i = 0; i<array_length(global.enemy_instances); i++) {
		var _inst = global.enemy_instances[i]
		var _type = _inst.object_index
		
		switch(_type) {
			case enemy_old_soul:
				buff_1 = true
				break
			case enemy_injured_soul:
				buff_2 = true
				break
			case enemy_ill_soul:
				buff_3 = true
				break
		}
		
		if(object_is_ancestor(_type, enemy_soul_base)) {
			_inst.hp = 0	
			_inst.killed_by_player = false
			return
		}
	}
}