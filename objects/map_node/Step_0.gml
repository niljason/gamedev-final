if (global.game_state != GAME_STATE.MAP) {
	exit;
}

var _hover = hover();
visitable();

if (_hover && mouse_check_button_pressed(mb_left) && !map_hud.travelling && !global.input_locked) {
	if (can_visit) {
		map_hud.travel_to_node(id)
	}
}

if (can_visit) {
	time += 0.1;
	var wave = sin(time) * 0.1;
	image_xscale = base_scale + wave;
	image_yscale = base_scale + wave;
} else {
	image_xscale = base_scale;
	image_yscale = base_scale;
}
