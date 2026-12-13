// Inherit the parent event
event_inherited();

energy = 2;
name = "Self Consumption";
targets_single_enemy = false;

energy_amount = 2;
siphon_amount = 1;
card_effects = [
	{
		statuses: [
			{
				name: "self_consumption",
				value: energy_amount,
				targets: {player: true, enemy: false, all_enemies: false},
			},
			{
				name: "self_consumption_siphon",
				value: siphon_amount,
				targets: {player: true, enemy: false, all_enemies: false},
			}, 		{
				name: "siphon",
				value: 0,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "Gain 2 more Energy per turn. At the start of your turn, apply 1 Siphon to yourself. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy_amount = 3;
	card_effects = [
		{
			statuses: [
				{
					name: "self_consumption",
					value: energy_amount,
					targets: {player: true, enemy: false, all_enemies: false},
				},
				{
					name: "self_consumption_siphon",
					value: siphon_amount,
					targets: {player: true, enemy: false, all_enemies: false},
				},
			],
		},
		{exhaust: true},
	];
	text = "Gain 3 more Energy per turn. At the start of your turn, apply 1 Siphon to yourself. Exhaust.";
	base_text = text;

	return true;
};
