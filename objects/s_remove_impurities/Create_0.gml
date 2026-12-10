// Inherit the parent event
event_inherited();

energy = 1;
name = "Remove Impurities";
targets_single_enemy = false;

card_effects = [
	{
		statuses: [
			{name: "weak", value: 0, remove_all: true, targets: {player: true, enemy: false, all_enemies: false}},
			{name: "vulnerable", value: 0, remove_all: true, targets: {player: true, enemy: false, all_enemies: false}},
			{name: "siphon", value: 0, remove_all: true, targets: {player: true, enemy: false, all_enemies: false}},
			{name: "ritual", value: 2, targets: {player: true, enemy: false, all_enemies: false}},
		],
	},
	{exhaust: true},
];

text = "Remove all debuffs. Gain 2 Ritual. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	card_effects = [
		{
			statuses: [
				{name: "weak", value: 0, remove_all: true, targets: {player: true, enemy: false, all_enemies: false}},
				{name: "vulnerable", value: 0, remove_all: true, targets: {player: true, enemy: false, all_enemies: false}},
				{name: "siphon", value: 0, remove_all: true, targets: {player: true, enemy: false, all_enemies: false}},
				{name: "ritual", value: 2, targets: {player: true, enemy: false, all_enemies: false}},
			],
		},
	];
	text = "Remove all debuffs. Gain 2 Ritual.";
	base_text = text;

	return true;
};
