event_inherited();

max_hp = 62;
hp = max_hp;

spawn_move = [{stun: true}]
base_moveset = [
	{
		statuses: [irandom(1) ? 
			{
				name: "weak",
				value: 2,
				targets: {enemy: false, all_enemies: false, player: true},
			} :
			{
				name: "vulnerable",
				value: 2,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
	{attack :{damage:4, hits:4}},
	{attack :{damage:4, hits:4}}
];

moveset = base_moveset