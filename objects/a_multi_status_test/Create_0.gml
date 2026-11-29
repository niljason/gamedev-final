// Inherit the parent event
event_inherited();
energy = 0;
name = "Statuses!";
text = "Gain 10 Ritual. Apply 3 Siphon";

card_effects = [
	{
		name: "statuses",
		statuses: [
		{
			name: "ritual",
			value: 10,
			targets: {
				player: true,
				enemy: false,
				all_enemies: false,
			}
		},
		{
			name: "siphon",
			value: 3,
			targets: {
				player: true,
				enemy: true,
				all_enemies: false,
			}
		}
		]
	}
	]