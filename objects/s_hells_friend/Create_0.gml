// Inherit the parent event
event_inherited();

energy = 0;
name = "Hell's Friend";
targets_single_enemy = false;

block_amount = 6;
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

text = $"If you have gained Ritual this turn, gain {block_amount} Block.";
base_text = "If you have gained Ritual this turn, gain X block.";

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
	text = $"If you have gained Ritual this turn, gain {block_amount} Block.";
	base_text = "If you have gained Ritual this turn, gain X block.";

	return true;
};
