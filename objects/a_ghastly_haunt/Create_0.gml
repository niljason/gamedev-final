// Inherit the parent event
event_inherited();
energy = 2;
name = "Ghastly Haunt";
targets_single_enemy = true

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

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	card_effects = [
		{attack: {damage: 14, hits: 1}},
		{
			statuses: [
				{
					name: "siphon",
					value: 3,
					targets: {player: false, enemy: true, all_enemies: false},
				}
			],
		}
	];
	text = "Deal 14 damage. Apply 3 Siphon.";
	base_text = "Deal X damage. Apply 3 Siphon.";

	return true;
};
