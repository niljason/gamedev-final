// Inherit the parent event
event_inherited();
energy = 0;
name = "Strengthen";
text = "Gain 1 Strength";

card_effects = [{
	name: "statuses",
	statuses: [
		{
			name: "strength",
			value: 1,
			targets: {
				player: true,
				enemy: false,
				all_enemies: false
			}
		}
	]
}]
