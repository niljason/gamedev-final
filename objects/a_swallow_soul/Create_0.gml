// Inherit the parent event
event_inherited();

energy = 3;
name = "Swallow Soul";
targets_single_enemy = true;
siphon_amount = 4;
card_effects = [
	{statuses: [{name: "siphon", value: siphon_amount, targets: {player: false, enemy: true, all_enemies: false},}]},
	{exhaust: true},
];
text = "Apply 4 Siphon. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) return false;
	upgraded = true;
	siphon_amount = 6;
	card_effects = [
		{statuses: [{name: "siphon", value: siphon_amount, targets: {player: false, enemy: true, all_enemies: false},}]},
		{exhaust: true},
	];
	text = "Apply 6 Siphon. Exhaust.";
	base_text = text;
	return true;
};
