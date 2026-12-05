function print(str) {
	show_debug_message(str);
}

function reset() {
	with (all) {
		instance_destroy();
	}
	room_goto(rm_main);
}

function hover() {
	var _mouse_x_gui = device_mouse_x_to_gui(0);
	var _mouse_y_gui = device_mouse_y_to_gui(0);
	return position_meeting(_mouse_x_gui, _mouse_y_gui, id);
}

function weighted_choose(_odds) {
	var _random = irandom_range(1, 100)
	var _sum = 0
	for(var i = 0; i<array_length(_odds); i++) {
		_sum += _odds[i]
		if(_sum >= _random) {
			return i	
		}
	}
}