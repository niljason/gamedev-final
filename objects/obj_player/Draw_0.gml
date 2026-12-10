if (global.game_state != GAME_STATE.MAP) {
	if (hit_flash > 0) {
		hit_flash--
		image_blend = c_red
	} else {
		image_blend = c_white
	}
	draw_self();
	var _hud_x = x - sprite_width / 2;
	var _hud_y = y - sprite_height / 2;
	draw_text(_hud_x, _hud_y - 48, string(hp) + "/" + string(max_hp));
	draw_status_icons(status_effects, x, _hud_y + sprite_height + 8);
}

