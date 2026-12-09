// Inherit the parent event
event_inherited();

energy = 2;
name = "Purge";
targets_single_enemy = true;

damage_per_siphon = 9;
card_effects = [
	{attack: {damage: 0, hits: 1, damage_per_siphon: damage_per_siphon}},
	{
		statuses: [
			{
				name: "siphon",
				value: 0,
				remove_all: true,
				targets: {player: false, enemy: true, all_enemies: false},
			}
		],
	},
	{push: 1},
];

text = $"Deal {damage_per_siphon} damage per Siphon. Remove all Siphon. Push 1.";
base_text = "Deal X damage per Siphon. Remove all Siphon. Push 1.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	damage_per_siphon = 12;
	card_effects = [
		{attack: {damage: 0, hits: 1, damage_per_siphon: damage_per_siphon}},
		{
			statuses: [
				{
					name: "siphon",
					value: 0,
					remove_all: true,
					targets: {player: false, enemy: true, all_enemies: false},
				}
			],
		},
		{push: 1},
	];
	text = $"Deal {damage_per_siphon} damage per Siphon. Remove all Siphon. Push 1.";
	base_text = "Deal X damage per Siphon. Remove all Siphon. Push 1.";

	return true;
};
