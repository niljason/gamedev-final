if (hovered || state == CARD_STATE.TARGETING || in_card_reward || state == CARD_STATE.DECK) {
	if (targets_single_enemy and mouse_y < room_height - 3 * sprite_height / 4 and state == CARD_STATE.TARGETING) {
		draw_curve(x, y - sprite_width / 2, mouse_x, mouse_y, 90, 80, 10)
	}
	draw_card_at(id, x, y);
	// draw_upgrade_preview(id);
}
