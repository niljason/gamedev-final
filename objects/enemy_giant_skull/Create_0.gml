event_inherited();

max_hp = 120;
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
	{
		statuses: [
			{
				name: "strength",
				value: 2,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		],
	},
	{attack: {damage: 4, hits: 2}}
];
