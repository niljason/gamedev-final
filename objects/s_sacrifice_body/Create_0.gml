// Inherit the parent event
event_inherited();

energy = 2;
name = "Sacrifice Body";
targets_single_enemy = false;

ritual_requirement = 10;
ritual_cost = 5;
block_amount = 30;
card_effects = [
	{
		conditional: {
			condition: {player_has_status: {name: "ritual", minimum: ritual_requirement}},
			effects: [
				{
					statuses: [
						{
							name: "ritual",
							value: -ritual_cost,
							targets: {player: true, enemy: false, all_enemies: false},
						},
					],
				},
				{block: block_amount},
			],
		},
	},
];

text = "If you have at least 10 Ritual, lose 5 Ritual and gain 30 Block.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	block_amount = 40;
	card_effects = [
		{
			conditional: {
				condition: {player_has_status: {name: "ritual", minimum: ritual_requirement}},
				effects: [
					{
						statuses: [
							{
								name: "ritual",
								value: -ritual_cost,
								targets: {player: true, enemy: false, all_enemies: false},
							},
						],
					},
					{block: block_amount},
				],
			},
		},
	];
	text = "If you have at least 10 Ritual, lose 5 Ritual and gain 40 Block.";
	base_text = text;

	return true;
};
