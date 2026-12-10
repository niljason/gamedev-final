// Inherit the parent event
event_inherited();

energy = 2;
name = "Ascension";
targets_single_enemy = false;

draw_amount = 2;
ritual_threshold = 13;
card_effects = [
	{
		statuses: [
			{
				name: "ascension",
				value: draw_amount,
				targets: {player: true, enemy: false, all_enemies: false},
			},
		],
	},
	{exhaust: true},
];

text = "At the start of your turn, draw 2 extra cards if you have over 13 Ritual. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 1;

	return true;
};
