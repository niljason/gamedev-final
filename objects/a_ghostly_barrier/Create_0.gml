// Inherit the parent event
event_inherited();

energy = 2;
name = "Ghostly Barrier";
targets_single_enemy = false;

block_amount = 20;
card_effects = [{block: block_amount}];
text = "Gain 20 Block.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) return false;
	upgraded = true;
	block_amount = 23;
	card_effects = [{block: block_amount}];
	text = "Gain 23 Block.";
	base_text = text;
	return true;
};
