var _hover = hover();

if (_hover && mouse_check_button_pressed(mb_left)) {
	var _encounter = random_encounter(id)
	start_combat(_encounter);
}
