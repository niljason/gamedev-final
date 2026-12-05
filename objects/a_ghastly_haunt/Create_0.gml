// Inherit the parent event
event_inherited();
energy = 1;
name = "Ghastly Haunt";

card_effects = [
	{attack: {damage: 13, hits: 1}},
	{
		statuses: [
			{
				name: "siphon",
				value: 2,
				targets: {player: false, enemy: true, all_enemies: false},
			}
		],
	}
];

text = $"Deal {card_effects[0].attack.damage} damage. Apply 2 Siphon.";
base_text = "Deal X damage. Apply 2 Siphon.";
