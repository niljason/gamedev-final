// Inherit the parent event
event_inherited();
energy = 2;
name = "Possess";
targets_single_enemy = true

damage = 9;
block_amount = 9;
ritual_amount = 2;
card_effects = [
	{attack: {damage: damage, hits: 1}},
	{block: block_amount},
	{
		statuses: [
			{
				name: "ritual",
				value: ritual_amount,
				targets: {player: true, enemy: false, all_enemies: false},
			}
		],
	}
];

text = $"Deal {damage} damage. Gain {block_amount} Block and {ritual_amount} Ritual.";
base_text = "Deal X damage. Gain 9 Block and 2 Ritual.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	damage = 11;
	block_amount = 11;
	ritual_amount = 3;
	card_effects = [
		{attack: {damage: damage, hits: 1}},
		{block: block_amount},
		{
			statuses: [
				{
					name: "ritual",
					value: ritual_amount,
					targets: {player: true, enemy: false, all_enemies: false},
				}
			],
		}
	];
	text = $"Deal {damage} damage. Gain {block_amount} Block and {ritual_amount} Ritual.";
	base_text = "Deal X damage. Gain 11 Block and 3 Ritual.";

	return true;
};
