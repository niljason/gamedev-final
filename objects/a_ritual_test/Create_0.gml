// Inherit the parent event
event_inherited();
energy = 1;
name = "Ritual";
text = "Gain 1 Ritual";
targets_single_enemy = false
card_effects = [
	{
		statuses: [
			{
				name: "ritual",
				value: 1,
				targets: {player: true, enemy: false, all_enemies: false},
			}
		],
	}
];
