// Inherit the parent event
event_inherited();

energy = 1;
name = "Solomonic Circle";
targets_single_enemy = false;

ritual_amount = 2;
card_effects = [
	{
		statuses: [
			{
				name: "solomonic_circle",
				value: ritual_amount,
				targets: {player: true, enemy: false, all_enemies: false},
			},		{
				name: "ritual",
				value: 0,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "At the start of your turn, gain 2 Ritual. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	ritual_amount = 3;
	card_effects = [
		{
			statuses: [
				{
					name: "solomonic_circle",
					value: ritual_amount,
					targets: {player: true, enemy: false, all_enemies: false},
				},
			],
		},
		{exhaust: true},
	];
	text = "At the start of your turn, gain 3 Ritual. Exhaust.";
	base_text = text;

	return true;
};
