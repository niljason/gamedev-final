event_inherited();

max_hp = 11;
hp = max_hp;

moveset = [
	{attack: {damage: 3, hits: 1}},
	{
		name: "statuses",
		statuses: [
			{
				name: "siphon",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
	{attack: {damage: 6, hits: 1}}
]

print("here")