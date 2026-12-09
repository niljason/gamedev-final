// Inherit the parent event
event_inherited();
energy = 1;
name = "Rites of Passage";
text = "Gain 3 Ritual. Draw 3 cards";
targets_single_enemy = false
card_effects = [
	{draw: 3},
	{
		statuses: [
			{
				name: "ritual",
				value: 3,
				targets: {player: true, enemy: false, all_enemies: false},
			}
		],
	},
	{exhaust: true}
];

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	text = "Gain 4 Ritual. Draw 3 cards";
	card_effects = [
		{draw: 3},
		{
			statuses: [
				{
					name: "ritual",
					value: 4,
					targets: {player: true, enemy: false, all_enemies: false},
				}
			],
		}
	];

	return true;
};
