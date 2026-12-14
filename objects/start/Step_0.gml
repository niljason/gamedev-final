hovered = hover()
if (hovered) {
	if (mouse_check_button_pressed(mb_left) and not pressed) {
		pressed = true
		move_to_room(rm_main)
	}
}