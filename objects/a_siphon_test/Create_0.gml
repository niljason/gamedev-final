// Inherit the parent event
event_inherited();
energy = 0;
name = "Siphon";
text = "Apply 2 Siphon";

card_effects = {
	statuses: [
		{
			name: "siphon",
			value: 2,
			targets: {
				player: false,
				enemy: true,
				all_enemies: false,
			}
		}
		]
}
