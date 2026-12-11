// Inherit the parent event
event_inherited();

energy = 1;
name = "Profane Offering";
targets_single_enemy = false;
retain = true;

ritual_amount = 100;
death_turns = 2;
card_effects = [
	{
		statuses: [
			{
				name: "ritual",
				value: ritual_amount,
				targets: {player: true, enemy: false, all_enemies: false},
			},
			{
				name: "die",
				value: death_turns,
				targets: {player: true, enemy: false, all_enemies: false},
			},
			{
				name: "die_active",
				value: 1,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "Retain. Gain 100 Ritual. In 2 turns, die. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	death_turns = 3;
	card_effects = [
		{
			statuses: [
				{
					name: "ritual",
					value: ritual_amount,
					targets: {player: true, enemy: false, all_enemies: false},
				},
				{
					name: "die",
					value: death_turns,
					targets: {player: true, enemy: false, all_enemies: false},
				},
				{
					name: "die_active",
					value: 1,
					targets: {player: true, enemy: false, all_enemies: false},
				},
			],
		},
		{exhaust: true},
	];
	text = "Retain. Gain 100 Ritual. In 3 turns, die. Exhaust.";
	base_text = text;

	return true;
};
