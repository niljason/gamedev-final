// Inherit the parent event
event_inherited();
energy = 1;
name = "Prepare";
text = "Gain 6 block and 1 Ritual";
targets_single_enemy = false
card_effects = [
	{block: 6},
	{
		statuses: [
			{
				name: "ritual",
				value: 1,
				targets: {player: true, enemy: false, all_enemies: false},
			}
		],
	}
];

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	text = "Gain 7 Block and 2 Ritual";
	card_effects = [
		{block: 7},
		{
			statuses: [
				{
					name: "ritual",
					value: 2,
					targets: {player: true, enemy: false, all_enemies: false},
				}
			],
		}
	];

	return true;
};
