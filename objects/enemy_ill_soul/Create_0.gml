event_inherited();

status_effects.ill_soul = 1

moveset = [{
	statuses: [
		{
			name: "siphon",
			value: 2,
			targets: {enemy: false, all_enemies: false, player: true},
		}
	],
}, {block: 10}]