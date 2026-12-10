event_inherited();

max_hp = 124;
hp = max_hp;

moveset = [
	{
		statuses: [
			{
				name: "freeze",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		]
	},
	{
		shuffle_top: {amount: 1, card: a_blob_card},
	},
	{attack: {damage: 4, hits: 8}}
];