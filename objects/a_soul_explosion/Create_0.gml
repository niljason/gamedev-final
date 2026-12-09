// Inherit the parent event
event_inherited();

energy = 1;
name = "Soul Explosion";
targets_single_enemy = true;

damage = 14;
draw_amount = 2;
card_effects = [
	{
		conditional: {
			condition: {target_has_status: "siphon"},
			effects: [
				{attack: {damage: damage, hits: 1}},
				{draw: draw_amount},
			],
		},
	},
];

text = $"If the enemy has Siphon, deal {damage} damage and draw {draw_amount} cards.";
base_text = "If the enemy has Siphon, deal X damage and draw 2 cards.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	draw_amount = 3;
	card_effects = [
		{
			conditional: {
				condition: {target_has_status: "siphon"},
				effects: [
					{attack: {damage: damage, hits: 1}},
					{draw: draw_amount},
				],
			},
		},
	];
	text = $"If the enemy has Siphon, deal {damage} damage and draw {draw_amount} cards.";
	base_text = "If the enemy has Siphon, deal X damage and draw 3 cards.";

	return true;
};
