event_inherited();

max_hp = 11;
hp = max_hp;

// TODO: in encounters and not here probably make each slime start with a different move

moveset = [
	{attack: {damage: 3, hits: 1}, pull: 1},
	{
		statuses: [
			{
				name: "siphon",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
	{attack: {damage: 3, hits: 1}, push: 1}
];
