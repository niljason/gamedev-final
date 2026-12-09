if (global.game_state != GAME_STATE.MAP) {
	exit;
}

var _hover = hover();
visitable();

if (_hover && mouse_check_button_pressed(mb_left)) {

	start_combat({grove_of_trees: [enemy_bloodroot_tree, enemy_bloodroot_tree, enemy_bloodroot_tree, enemy_bloodroot_tree]});
}

time += 0.1;
var wave = sin(time) * 0.1;
image_xscale = base_scale + wave;
image_yscale = base_scale + wave;