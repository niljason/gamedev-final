// Inherit the parent event
event_inherited();

energy = 2;
name = "Leech";
targets_single_enemy = false;
innate = true;

card_effects = [
	{
		statuses: [
			{
				name: "leech",
				value: 1,
				targets: {player: true, enemy: false, all_enemies: false},
			},
						{
				name: "siphon",
				value: 0,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "Innate. Whenever you Siphon, draw 1 card. Exhaust.";
base_text = text;
