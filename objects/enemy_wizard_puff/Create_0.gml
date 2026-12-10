event_inherited();

max_hp = 9;
hp = max_hp;

moveset = [
	{
		statuses: [
			{
				name: "strength",
				value: 2,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		],
	},
	{attack: {damage: 10, hits: 1}},
	{
		statuses: [
			{
				name: "weak",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	}
];
