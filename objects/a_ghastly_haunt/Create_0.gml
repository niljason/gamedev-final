// Inherit the parent event
event_inherited();
energy = 1;
name = "Ghastly Haunt";
text = "Deal 13 damage. Apply 2 Siphon";
base_text = text

card_effects = [
		{attack: {damage:13, hits: 1}},
	{
		statuses: [{
			name: "siphon",
			value: 2,
			targets: {player: false, enemy: true, all_enemies: false},
		}]
	}
];
