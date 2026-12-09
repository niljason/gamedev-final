// Inherit the parent event
event_inherited();

energy = 2;
name = "Phase Through";
targets_single_enemy = false;
retain = true;

block_amount = 16;
card_effects = [
	{block: block_amount},
	{shuffle: true},
];

text = $"Gain {block_amount} Block. Retain. Shuffle.";
base_text = "Gain X Block. Retain. Shuffle";

apply_upgrade = function() {
	if (upgraded) return false;
	upgraded = true;
	block_amount = 20;
	card_effects = [
		{block: block_amount},
		{shuffle: true},
	];
	text = $"Gain {block_amount} Block. Retain. Shuffle.";
	base_text = "Gain X Block. Retain. Shuffle.";
	return true;
};
