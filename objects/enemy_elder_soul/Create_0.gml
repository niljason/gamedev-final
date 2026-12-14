event_inherited();

status_effects.elder_soul = 1

moveset = [{
	statuses: [
		{
			name: "weak",
			value: 1,
			targets: {enemy: false, all_enemies: false, player: true},
		}
	],
}, {block: 10}]