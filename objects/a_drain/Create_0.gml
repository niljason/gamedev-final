// Inherit the parent event
event_inherited();
energy = 1;
name = "Drain";
text = "Apply 1 Siphon.";
targets_single_enemy = true
card_effects = [
	{
		statuses: [
			{
				name: "siphon",
				value: 1,
				targets: {player: false, enemy: true, all_enemies: false},
			}
		],
	},
];

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 0;

	return true;
};
