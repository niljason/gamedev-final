event_inherited();

max_hp = 100;
hp = max_hp;

moveset = [
	{attack: {damage: 15, hits: 1}}, 
	{attack: {damage: 1, hits: 5}},
	{
		statuses: [
			{
				name: "strength",
				value: 3,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		],
	},
];
