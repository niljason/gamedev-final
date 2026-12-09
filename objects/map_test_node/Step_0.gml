if (global.game_state != GAME_STATE.MAP) {
	exit;
}

var _hover = hover();
visitable();

if (_hover && mouse_check_button_pressed(mb_left)) {

	start_combat({guardians: [enemy_guardian_1, enemy_guardian_2, enemy_guardian_3]});
}

time += 0.1;
var wave = sin(time) * 0.1;
image_xscale = base_scale + wave;
image_yscale = base_scale + wave;