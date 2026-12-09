// Inherit the parent event
event_inherited();
energy = 1;
atk_val = 6;
name = "Strike";
targets_single_enemy = true
card_effects = [{attack: {damage: atk_val, hits: 1}}];

text = $"Deal {card_effects[0].attack.damage} damage";
base_text = "Deal X damage";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	atk_val = 9;
	card_effects = [{attack: {damage: atk_val, hits: 1}}];
	text = $"Deal {atk_val} damage";

	return true;
};
