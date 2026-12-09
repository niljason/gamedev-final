// Inherit the parent event
event_inherited();
energy = 0;
name = "Strengthen";
text = "Gain 1 Strength";
targets_single_enemy = false
card_effects = [
	{
		statuses: [
			{
				name: "strength",
				value: 1,
				targets: {player: true, enemy: false, all_enemies: false},
			}
		],
	}
];
