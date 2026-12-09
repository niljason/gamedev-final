// Inherit the parent event
event_inherited();
energy = 1;
name = "Covet";
text = "Gain 7 Block. Apply 1 Siphon. Pull 1";
targets_single_enemy = true
card_effects = [
	{block: 7},
	{pull: 1},
	{
		statuses: [
			{
				name: "siphon",
				value: 1,
				targets: {player: false, enemy: true, all_enemies: false},
			}
		],
	}
];

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	text = "Gain 9 Block. Apply 1 Siphon. Pull 1";
	card_effects = [
		{block: 9},
		{pull: 1},
		{
			statuses: [
				{
					name: "siphon",
					value: 1,
					targets: {player: false, enemy: true, all_enemies: false},
				}
			],
		}
	];

	return true;
};
