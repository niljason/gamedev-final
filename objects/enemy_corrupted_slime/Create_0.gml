event_inherited();

max_hp = 124;
hp = max_hp;

moveset = [
	{freeze: true},
	{
		shuffle_top: {amount: 1, card: a_blob_card},
		statuses: [
			{
				name: "strength",
				value: 5,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		],
	},
	{attack: {damage: 4, hits: 6}}
];

function apply_freeze() {
	global.power_effects.freeze = true
	array_shift(moveset)
	move_index = 0
	needs_damage_recalculation = true
}