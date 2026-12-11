event_inherited();

max_hp = 40;
hp = max_hp;

moveset = [
	{
		statuses: [
			{
				name: "flames_of_hell",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		]
	},
	{attack: {damage: 3, hits: 5}}, 
	{attack: {damage: 10, hits: 1}},
];
