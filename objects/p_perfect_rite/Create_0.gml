// Inherit the parent event
event_inherited();

energy = 2;
name = "Perfect Rite";
targets_single_enemy = false;

card_effects = [
	{
		statuses: [
			{
				name: "perfect_rite",
				value: 1,
				targets: {player: true, enemy: false, all_enemies: false},
			},			{
				name: "ritual",
				value: 0,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "Ritual no longer decays. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 1;

	return true;
};
