if (global.game_state != GAME_STATE.MAP) {
	exit;
}

var _hover = hover();
visitable();

if (_hover && mouse_check_button_pressed(mb_left)) {
	if (can_visit) {
		global.current_encounter = id;
		var _encounter = random_encounter(id);
		start_combat(_encounter);
		print(global.easy_encounter)
		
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
