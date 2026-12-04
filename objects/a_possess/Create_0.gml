// Inherit the parent event
event_inherited();
energy = 1;
name = "Possess";
text = "Deal 9 damage. Gain 9 Block and 2 Ritual";
base_text = text

card_effects = [
		{attack: {damage:9, hits: 1}},

	{
		block: 9,
		statuses: [{
			name: "ritual",
			value: 1,
			targets: {player: true, enemy: false, all_enemies: false},
		}]
	}
];
