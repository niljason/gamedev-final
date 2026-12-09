// Inherit the parent event
event_inherited();
energy = 3;
name = "Reaper";
text = "Heal equal to siphon on the target. Exhaust.";
targets_single_enemy = true
card_effects = [{heal: 3}, {exhaust: true}];

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 2;

	return true;
};
