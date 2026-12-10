event_inherited();

max_hp = 333;
hp = max_hp

second_phase_hp = 666
buff_1 = false
buff_2 = false
buff_3 = false

moveset = [
	{attack: {damage: 10, hits: 2}},
	{block_conduits: 20},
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

function give_conduits_block(_value) {
	with(enemy_conduit_base) {
		status_effects.block += _value
	}
}

function absorb_conduit() {
	for(var i = 0; i<array_length(global.enemy_instances); i++) {
		var _inst = global.enemy_instances[i]
		if(object_is_ancestor(_inst, enemy_conduit_base)) {
			enemy_death(_inst)	
		}
	}
}