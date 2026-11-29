// Inherit the parent event
event_inherited();
energy = 0;
name = "Weak";
text = "Apply 2 Weak";

card_effects = {
	statuses: [
		{
			name: "weak",
			value: 2,
			targets: {
				player: false,
				enemy: true,
				all_enemies: false,
			}
		}
	]
}
