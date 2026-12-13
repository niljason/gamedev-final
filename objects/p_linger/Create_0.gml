// Inherit the parent event
event_inherited();

energy = 1;
name = "Linger";
targets_single_enemy = false;

siphon_amount = 1;
card_effects = [
	{
		statuses: [
			{
				name: "linger",
				value: siphon_amount,
				targets: {player: true, enemy: false, all_enemies: false},
			},			{
				name: "siphon",
				value: 0,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "At the start of your turn, apply 1 Siphon to a random enemy. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	siphon_amount = 2;
	card_effects = [
		{
			statuses: [
				{
					name: "linger",
					value: siphon_amount,
					targets: {player: true, enemy: false, all_enemies: false},
				},
			],
		},
		{exhaust: true},
	];
	text = "At the start of your turn, apply 2 Siphon to a random enemy. Exhaust.";
	base_text = text;

	return true;
};
