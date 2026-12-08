// Inherit the parent event
event_inherited();
energy = 1;
name = "Prepare";
text = "Gain 6 block and 1 Ritual";
targets_single_enemy = false
card_effects = [
	{block: 6},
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
