event_inherited();

max_hp = 45;
hp = max_hp;

// phase = 0 in parent
// update to 1 when enraged

moveset = [
	{shuffle: {amount: 2, card: a_burn_card}},
	{attack: {damage: 10, hits: 1}}
];

enraged_moveset = [
	{shuffle: {amount: 2, card: a_burn_card}, attack: {damage: 3, hits: 2}},
	{
		attack: {damage: 10, hits: 1},
		statuses: [
			{
				name: "strength",
				value: 3,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		],
	},
	{attack: {damage: 10, hits: 2}}
];
