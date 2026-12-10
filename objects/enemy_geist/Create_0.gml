event_inherited();

max_hp = 20;
hp = max_hp;

moveset = [
	{attack: {damage: 4, hits: 2}},
	{
		statuses: [
			{
				name: "vulnerable",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
];
