// Inherit the parent event
event_inherited();

energy = 2;
name = "Ghostly Barrier";
targets_single_enemy = false;

block_amount = 14;
card_effects = [{block: block_amount}];
text = "Gain 14 Block.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) return false;
	upgraded = true;
	block_amount = 17;
	card_effects = [{block: block_amount}];
	text = "Gain 17 Block.";
	base_text = text;
	return true;
};
