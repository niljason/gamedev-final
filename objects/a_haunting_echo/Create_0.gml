// Inherit the parent event
event_inherited();

energy = 0;
name = "Haunting Echo";
targets_single_enemy = true;
return_to_hand_on_siphon = true;

damage = 4;
card_effects = [{attack: {damage: damage, hits: 1}}];

text = $"Deal {damage} damage. Whenever you apply Siphon, return this to your hand from the discard pile.";
base_text = "Deal X damage. Whenever you apply Siphon, return this to your hand from the discard pile.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	damage = 6;
	card_effects = [{attack: {damage: damage, hits: 1}}];
	text = $"Deal {damage} damage. Whenever you apply Siphon, return this to your hand from the discard pile.";

	return true;
};
