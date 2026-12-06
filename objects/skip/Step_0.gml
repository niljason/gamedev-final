if (not visible) {
	return
}

hovered = hover()
if (hovered) {
	if (mouse_check_button_pressed(mb_left)) {
		// tell deck manager we're skipping
		with (deck_manager) {
			move_reward_states(-1);
		}
	 }
}