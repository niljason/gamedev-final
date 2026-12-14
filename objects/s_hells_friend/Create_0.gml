// Inherit the parent event
event_inherited();

energy = 0;
name = "Hell's Friend";
targets_single_enemy = false;

block_amount = 6;
card_effects = [
	{
		block: 4
	},
	{
		conditional: {
			condition: {player_gained_status: "ritual"},
			effects: [
				{block: block_amount},
			],
		},
	},
];

text = $"Gain 4 block. If you have gained Ritual this turn, gain another {block_amount} Block.";
base_text = "Gain 4 block. If you have gained Ritual this turn, gain another X block.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	block_amount = 8;
	card_effects = [
		{
			conditional: {
				condition: {player_gained_status: "ritual"},
				effects: [
					{block: block_amount},
				],
			},
		},
	];
	text = $"Gain 4 block. If you have gained Ritual this turn, gain another {block_amount} Block.";
	base_text = "Gain 4 block. If you have gained Ritual this turn, gain another X block.";

	return true;
};
