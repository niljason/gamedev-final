event_inherited();

max_hp = 333;
hp = max_hp
sundering = false

status_effects.soul_eater = 1

moveset = [
	{attack: {damage: 10, hits: 2}},
	{statuses: [
		{
			name: "vulnerable",
			value: 2,
			targets: {enemy: false, all_enemies: false, player: true},
		}
	]},
	{attack: {damage: 4, hits: 8}},
	{mystery: true}
];

second_phase_moveset = [
	{
		attack: {damage: 16, hits: 2}, 
		cards: {amount: 1, card: a_burn_card, where: "top_draw"}, 
		cards: {amount: 1, card: a_burn_card, where: "discard"}
	},
	{attack: {damage: 6, hits: 6}},
	{block: 20,
		statuses: [
			{
				name: "strength",
				value: 4,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		]
	},
]

injured_soul_move = {attack: {damage: 15, hits: 1}}

function absorb_soul() {
	for(var i = 0; i<array_length(global.enemy_instances); i++) {
		var _inst = global.enemy_instances[i]
		if (_inst.object_index == enemy_soul_eater) {
			continue
		}
		var _type = _inst.object_index
		
		switch(_type) {
			case enemy_elder_soul:
				status_effects.strength += 5
				break
			case enemy_injured_soul:
				sundering = true
				array_push(second_phase_moveset, injured_soul_move)
				break
			case enemy_ill_soul:
				max_hp += 333
				hp += 333
				break
		}
		
		if(object_is_ancestor(_type, enemy_soul_base)) {
			_inst.hp = 0	
			_inst.killed_by_player = false
			return
		}
	}
}

function choose_move() {
	// if no souls are alive, phase 2
	// otherwise, phase 1
	if (sundering) {
		status_effects.sunderer = (status_effects.sunderer % 4) + 1;
	}
	if (!instance_exists(enemy_soul_base)) {
		status_effects.soul_eater = 0
		moveset = second_phase_moveset
	}
	move_index = (move_index + 1) % array_length(moveset);
}