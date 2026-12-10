if (global.game_state != GAME_STATE.MAP) {
	exit;
}

var _hover = hover();
visitable();

if (_hover && mouse_check_button_pressed(mb_left)) {

	start_combat({test: [enemy_weakening_conduit, enemy_paralyzing_conduit ,enemy_crippling_conduit ,enemy_chained_one]});
}

time += 0.1;
var wave = sin(time) * 0.1;
image_xscale = base_scale + wave;
image_yscale = base_scale + wave;