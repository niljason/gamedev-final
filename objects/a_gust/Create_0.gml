// Inherit the parent event
event_inherited();

energy = 2;
name = "Gust";
targets_single_enemy = true;

damage = 22;
card_effects = [
	{attack: {damage: damage, hits: 1}},
	{push: 1},
];

text = $"Deal {damage} damage. Push 1.";
base_text = "Deal X damage. Push 1.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	damage = 26;
	card_effects = [
		{attack: {damage: damage, hits: 1}},
		{push: 1},
	];
	text = $"Deal {damage} damage. Push 1.";

	return true;
};
