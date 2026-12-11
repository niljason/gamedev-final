if (!hovered && state != CARD_STATE.TARGETING && !in_card_reward && state != CARD_STATE.DECK) {
	draw_card_at(id, x, y);
}