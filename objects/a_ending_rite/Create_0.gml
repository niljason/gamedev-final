// Inherit the parent event
event_inherited();

energy = 2;
name = "Ending Rite";
targets_single_enemy = true;

damage = 12;
ritual_bonus_damage = 20;
card_effects = [
	{
		attack: {
			damage: damage,
			hits: 1,
			bonus_damage_if_player_status: {
				name: "ritual",
				minimum: 10,
				damage: ritual_bonus_damage,
			},
		},
	},
];

text = "Deal 12 damage. If you have 10 Ritual, deal 20 more damage.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	damage = 15;
	ritual_bonus_damage = 30;
	card_effects = [
		{
			attack: {
				damage: damage,
				hits: 1,
				bonus_damage_if_player_status: {
					name: "ritual",
					minimum: 10,
					damage: ritual_bonus_damage,
				},
			},
		},
	];
	text = "Deal 15 damage. If you have 10 Ritual, deal 30 more damage.";
	base_text = text;

	return true;
};
