// Inherit the parent event
event_inherited();

energy = 1;
name = "Plague";
targets_single_enemy = false;

damage_bonus_percent = 25;
card_effects = [
	{
		statuses: [
			{
				name: "plague",
				value: damage_bonus_percent,
				targets: {player: true, enemy: false, all_enemies: false},
			},	{
				name: "siphon",
				value: 0,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "Enemies with Siphon take 25% additional damage. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	damage_bonus_percent = 50;
	card_effects = [
		{
			statuses: [
				{
					name: "plague",
					value: damage_bonus_percent,
					targets: {player: true, enemy: false, all_enemies: false},
				},
			],
		},
		{exhaust: true},
	];
	text = "Enemies with Siphon take 50% additional damage. Exhaust.";
	base_text = text;

	return true;
};
