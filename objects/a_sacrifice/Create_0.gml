// Inherit the parent event
event_inherited();

energy = 1;
name = "Sacrifice";
targets_single_enemy = true;

attack_damage = 8;
ritual_amount = 3;
card_effects = [
	{attack: {damage: attack_damage, hits: 1}},
	{
		statuses: [
			{
				name: "ritual",
				value: ritual_amount,
				targets: {player: true, enemy: false, all_enemies: false},
			}
		],
	},
];

text = $"Deal {attack_damage} damage. Gain {ritual_amount} Ritual.";
base_text = "Deal X damage. Gain 3 Ritual.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	ritual_amount = 4;
	attack_damage = 12;
	card_effects = [
		{attack: {damage: attack_damage, hits: 1}},
		{
			statuses: [
				{
					name: "ritual",
					value: ritual_amount,
					targets: {player: true, enemy: false, all_enemies: false},
				}
			],
		},
	];
	text = $"Deal {attack_damage} damage. Gain {ritual_amount} Ritual.";
	base_text = "Deal X damage. Gain 4 Ritual.";

	return true;
};
