// Inherit the parent event
event_inherited();

energy = 1;
name = "Lick";
targets_single_enemy = true;

siphon_amount = 1;
card_effects = [
	{attack: {damage: 1, hits: 1}},
	{pull: 1},
	{
		statuses: [
			{
				name: "siphon",
				value: siphon_amount,
				targets: {player: false, enemy: true, all_enemies: false},
			}
		],
	},
];

text = "Deal 1 damage. Pull 1. Apply 1 Siphon.";
base_text = "Deal X damage. Pull 1. Apply 1 Siphon.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	siphon_amount = 2;
	card_effects = [
		{attack: {damage: 1, hits: 1}},
		{pull: 1},
		{
			statuses: [
				{
					name: "siphon",
					value: siphon_amount,
					targets: {player: false, enemy: true, all_enemies: false},
				}
			],
		},
	];
	text = "Deal 1 damage. Pull 1. Apply 2 Siphon.";
	base_text = "Deal X damage. Pull 1. Apply 2 Siphon.";

	return true;
};
