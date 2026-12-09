// Inherit the parent event
event_inherited();

energy = 3;
name = "Summon";
targets_single_enemy = false;

ritual_amount = 5;
card_effects = [
	{statuses: [{name: "ritual", value: ritual_amount, targets: {player: true, enemy: false, all_enemies: false},}]},
	{exhaust: true},
];

text = "Gain 5 Ritual. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) return false;
	upgraded = true;
	ritual_amount = 8;
	card_effects = [
		{statuses: [{name: "ritual", value: ritual_amount, targets: {player: true, enemy: false, all_enemies: false},}]},
		{exhaust: true},
	];
	text = "Gain 8 Ritual. Exhaust.";
	base_text = text;
	return true;
};
