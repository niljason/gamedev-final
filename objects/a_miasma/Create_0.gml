// Inherit the parent event
event_inherited();

energy = 3;
name = "Miasma";
targets_single_enemy = true;

siphon_amount = 1;
card_effects = [
	{attack: {damage: 12, hits: 1}},
	{
		statuses: [
			{
				name: "siphon",
				value: siphon_amount,
				targets: {player: false, enemy: true, all_enemies: true},
			}
		],
	},
];

text = "Deal 12 damage. Apply 1 Siphon to all enemies.";
base_text = "Deal X damage. Apply 1 Siphon to all enemies.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	siphon_amount = 2;
	card_effects = [
		{attack: {damage: 12, hits: 1}},
		{
			statuses: [
				{
					name: "siphon",
					value: siphon_amount,
					targets: {player: false, enemy: true, all_enemies: true},
				}
			],
		},
	];
	text = "Deal 12 damage. Apply 2 Siphon to all enemies.";
	base_text = "Deal X damage. Apply 2 Siphon to all enemies.";

	return true;
};
