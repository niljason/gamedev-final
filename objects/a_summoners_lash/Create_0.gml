// Inherit the parent event
event_inherited();

energy = 2;
name = "Summoner's Lash";
targets_single_enemy = true;

damage = 18;
ritual_amount = 4;
card_effects = [
	{
		attack: {
			damage: damage,
			hits: 1,
			next_turn_ritual_on_unblocked: ritual_amount,
		},
	},
	{pull: 1},
];

text = $"Deal {damage} damage. If this attack deals unblocked damage, gain {ritual_amount} Ritual next turn. Pull 1.";
base_text = "Deal X damage. If this attack deals unblocked damage, gain 4 Ritual next turn. Pull 1.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	ritual_amount = 6;
	card_effects = [
		{
			attack: {
				damage: damage,
				hits: 1,
				next_turn_ritual_on_unblocked: ritual_amount,
			},
		},
		{pull: 1},
	];
	text = $"Deal {damage} damage. If this attack deals unblocked damage, gain {ritual_amount} Ritual next turn. Pull 1.";
	base_text = "Deal X damage. If this attack deals unblocked damage, gain 6 Ritual next turn. Pull 1.";

	return true;
};
