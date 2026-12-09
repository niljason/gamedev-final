if (keyboard_check_pressed(vk_f11)) {
	window_set_fullscreen(!window_get_fullscreen());
}

if (room == rm_main and map_built == false) {
	build_map()
	map_built = true
}

if (room == rm_main and global.game_state == GAME_STATE.MAP) {
	scroll_map();
}

// dev tool
if(keyboard_check_pressed(ord("R"))) {
	game_restart()
}
