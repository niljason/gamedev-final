// Inherit the parent event
event_inherited();
energy = 1;
name = "Possess";
targets_single_enemy = true

card_effects = [
	{attack: {damage: 9, hits: 1}},
	{block: 9},
	{
		statuses: [
			{
				name: "ritual",
				value: 2,
				targets: {player: true, enemy: false, all_enemies: false},
			}
		],
	}
];

text = $"Deal {card_effects[0].attack.damage} damage. Gain 9 Block and 2 Ritual.";
base_text = "Deal X damage. Gain 9 Block and 2 Ritual.";
