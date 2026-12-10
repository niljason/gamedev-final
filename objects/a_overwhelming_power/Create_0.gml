// Inherit the parent event
event_inherited();

energy = 3;
name = "Overwhelming Power";
targets_single_enemy = false;

ritual_threshold = 18;
damage = 100;
card_effects = [
	{
		statuses: [
			{
				name: "ritual",
				value: 0,
				remove_all: true,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{
		conditional: {
			condition: {player_has_status: {name: "ritual", minimum: ritual_threshold}},
			effects: [
				{attack_all: {damage: damage, hits: 1}},
			],
		},
	},
];

text = "Remove all Ritual. If more than 17 Ritual is removed, deal 100 damage to all enemies.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	ritual_threshold = 16;
	card_effects = [
		{
			statuses: [
				{
					name: "ritual",
					value: 0,
					remove_all: true,
					targets: {player: true, enemy: false, all_enemies: false},
				},
			],
		},
		{
			conditional: {
				condition: {player_has_status: {name: "ritual", minimum: ritual_threshold}},
				effects: [
					{attack_all: {damage: damage, hits: 1}},
				],
			},
		},
	];
	text = "Remove all Ritual. If more than 15 Ritual is removed, deal 100 damage to all enemies.";
	base_text = text;

	return true;
};
