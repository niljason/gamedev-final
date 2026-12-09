// Inherit the parent event
event_inherited();

energy = 1;
name = "Float";
targets_single_enemy = false;

block_amount = 8;
next_turn_draw_amount = 2;
card_effects = [
	{block: block_amount},
	{statuses: [{name: "next_turn_draw", value: next_turn_draw_amount, targets: {player: true, enemy: false, all_enemies: false},}]},
];

text = "Gain 8 Block. Next turn, draw 2 more cards.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) return false;
	upgraded = true;
	block_amount = 10;
	next_turn_draw_amount = 3;
	card_effects = [
		{block: block_amount},
		{statuses: [{name: "next_turn_draw", value: next_turn_draw_amount, targets: {player: true, enemy: false, all_enemies: false},}]},
	];
	text = "Gain 10 Block. Next turn, draw 3 more cards.";
	base_text = text;
	return true;
};
