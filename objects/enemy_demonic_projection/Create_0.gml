event_inherited();

max_hp = 45;
hp = max_hp;

moveset = [
	{attack: {damage: 2, hits: 7}},
	{
		statuses: [
			{
				name: "strength",
				value: 1,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		],
	},
	{attack: {damage: 8, hits: 1}}
];
