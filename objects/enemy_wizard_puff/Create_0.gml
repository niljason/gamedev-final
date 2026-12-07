event_inherited();

max_hp = 13;
hp = max_hp;

moveset = [
	{
		statuses: [
			{
				name: "weak",
				value: 2,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
	{attack: {damage: 10, hits: 1}}
];
