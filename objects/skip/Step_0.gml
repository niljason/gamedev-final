if (not visible) {
	is_displayed = false
	return
}
is_displayed = true

hovered = hover()

if (hovered) {
	if (mouse_check_button_pressed(mb_left)) {
		with (trinket_base) {
			if (in_reward) {
				instance_destroy()
			}
		}
		
		with (deck_manager) {
			move_reward_states(-1)
		}
	}
}