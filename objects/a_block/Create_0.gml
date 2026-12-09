// Inherit the parent event
event_inherited();

energy = 1;
block_val = 5;
name = "Defend";
text = "Gain 5 Block.";
base_text = text;
targets_single_enemy = false

card_effects = [
	{block: block_val},
];

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	block_val = 8;
	text = "Gain 8 Block.";
	base_text = text;
	card_effects = [
		{block: block_val},
	];

	return true;
};
