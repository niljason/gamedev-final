// Inherit the parent event
event_inherited();
energy = 1;
name = "Scare";
targets_single_enemy = true
card_effects = [{attack: {damage: 6, hits: 1}}, {push: 2}];

text = $"Deal {card_effects[0].attack.damage} damage. Push 2";
base_text = "Deal X damage. Push 2";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	card_effects = [{attack: {damage: 10, hits: 1}}, {push: 2}];
	text = "Deal 10 damage. Push 2";

	return true;
};
