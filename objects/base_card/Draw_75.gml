if ((in_hand && hovered) || in_card_reward || state == CARD_STATE.TARGETING) {
	if (targets_single_enemy and mouse_y < room_height - sprite_height / 2 and state == CARD_STATE.TARGETING) {
		
		draw_curve(x, y - sprite_width / 2, mouse_x, mouse_y, 90, 500)

	}
	draw_card_at(id, x, y);
}
