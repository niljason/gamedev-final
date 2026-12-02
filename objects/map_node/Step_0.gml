var _hover = hover();

if (_hover && mouse_check_button_pressed(mb_left)) {
	if(is_undefined(global.current_encounter)) {
		return
	}
	
	if(!array_contains(global.current_encounter.next_node, id)) {
		return	
	}
	
	global.current_encounter = id
	print()
	var _encounter = random_encounter(id)
	start_combat(_encounter);
}
