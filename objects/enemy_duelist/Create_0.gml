event_inherited();

max_hp = 80
hp = max_hp

moveset = [
	{attack: {damage: 20, hits: 1}, push: 3},
	{block: 20, pull: 1}, // implement sharpen here
	{pull: 1, name: "statuses", statuses: 
		[{ name: "vulnerable", value: 2, targets: { enemy: false, all_enemies: false, player: true }}]
	}, // applied but no effect
	{pull: 1} // sharpen
]