event_inherited();

max_hp = 45;
hp = max_hp;

moveset = [
	{attack: {damage: 2, hits: 7}},
	{
		name: "statuses",
		statuses: [
			{
				name: "strength",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
	{attack: {damage: 8, hits: 1}}
]
