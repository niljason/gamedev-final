// Inherit the parent event
event_inherited();

energy = 0;
name = "Bully";
targets_single_enemy = true;

base_damage = 5;
damage_per_siphon = 2;
card_effects = [
	{
		attack: {
			damage: base_damage,
			hits: 1,
			damage_per_siphon: damage_per_siphon,
		},
	},
];

text = "Deal 5 damage. Deal 2 more damage per Siphon.";
base_text = "Deal X damage. Deal 2 more damage per Siphon.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	damage_per_siphon = 3;
	card_effects = [
		{
			attack: {
				damage: base_damage,
				hits: 1,
				damage_per_siphon: damage_per_siphon,
			},
		},
	];
	text = "Deal 5 damage. Deal 3 more damage per Siphon.";
	base_text = "Deal X damage. Deal 3 more damage per Siphon.";

	return true;
};
