if (keyboard_check_pressed(vk_f11)) {
	window_set_fullscreen(!window_get_fullscreen());
}

if (global.game_state == GAME_STATE.MAP) {
	scroll_map();
}
