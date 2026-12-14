// Inherit the parent event
event_inherited();

energy = 3;
name = "Defiled";
targets_single_enemy = false;

card_effects = [
	{
		statuses: [
			{
				name: "defiled",
				value: 1,
				targets: {player: true, enemy: false, all_enemies: false},
			},
			{
				name: "siphon",
				value: 0,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "Whenever you deal unblocked attack damage, apply 1 Siphon. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 2;

	return true;
};
