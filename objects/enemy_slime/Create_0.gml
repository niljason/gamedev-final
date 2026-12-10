event_inherited();

max_hp = 11;
hp = max_hp;

spawn_move = [{stun: true}]
base_moveset = [
	{attack: {damage: 4, hits: 1}, pull: 1},
	{
		statuses: [
			{
				name: "siphon",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
	{attack: {damage: 4, hits: 1}, push: 1}
];

moveset = base_moveset