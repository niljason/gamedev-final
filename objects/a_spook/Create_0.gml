// Inherit the parent event
event_inherited();

energy = 1;
name = "Spook";
targets_single_enemy = true;
card_effects = [
	{statuses: [{name: "weak", value: 2, targets: {player: false, enemy: true, all_enemies: false},}]},
	{push: 1},
];
text = "Apply 2 Weak. Push 1.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) return false;
	upgraded = true;
	energy = 0;
	return true;
};
