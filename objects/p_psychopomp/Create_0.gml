// Inherit the parent event
event_inherited();

energy = 2;
name = "Psychopomp";
targets_single_enemy = false;
innate = true;

card_effects = [
	{
		statuses: [
			{
				name: "psychopomp",
				value: 1,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "Innate. Whenever you Siphon, draw 1 card. Exhaust.";
base_text = text;
