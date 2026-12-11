// Inherit the parent event
event_inherited();

energy = 1;
name = "Peek";
targets_single_enemy = false;

card_effects = [
	{
		view_pile:
			{
				pile_key: "draw",
				pile_label: "Select one card",
				options: {
					top_deck: true,
					viewed_cards: 3,
					selection: true,
					num_selected_cards: 1,
					card_callback: function(card) {
						// remove the card from draw and put it in your hand
						// iterates backwards because the top of the draw pile is popped
						for (var i = array_length(deck_manager.draw) - 1; i >= 0; i--) {
							if (deck_manager.draw[i].id == card.id) {
								array_delete(deck_manager.draw, i, 1)
								break
							}
						}
						with (deck_manager) {
							card.y = hand_y;
							card.card_original_y = hand_y;
							card.target_y = hand_y - global.card_height * 3 / 4;
							card.in_hand = true;
							card.state = CARD_STATE.HAND
							card.visible = true
							array_push(hand, card);
							hand_needs_reposition = true;
						}
					}
				}
			}
	},
];

text = "Look at the top 3 cards of your draw pile and put one of them into your hand.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 0;

	return true;
};
