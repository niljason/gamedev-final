// Inherit the parent event
event_inherited();

energy = 3;
name = "Meat Shield";
targets_single_enemy = true;

card_effects = [{block: 15}, {pull: 2}];
text = "Gain 15 Block. Pull 2.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) return false;
	upgraded = true;
	energy = 2;
	return true;
};
