var _hover = hover();

if (_hover && mouse_check_button_pressed(mb_left)) {
	print("here")
	if(is_undefined(global.current_encounter)) {
		global.current_encounter = id
		var _encounter = random_encounter(id)
		start_combat(_encounter);
	}
}
