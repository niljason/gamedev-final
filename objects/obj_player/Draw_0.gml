if (global.game_state != GAME_STATE.MAP) {
	if (hit_flash > 0) {
		hit_flash--
		image_blend = c_red
	} else {
		image_blend = c_white
	}
	draw_self()
	draw_hp_bar(hp, max_hp, x, y - sprite_height / 2 - 24, abs(sprite_width))
	draw_hp_bar(hp, max_hp, x, y - sprite_height / 2 - 24, abs(sprite_width), status_effects.block)
	draw_status_icons(status_effects, x, y + sprite_height / 2 + 8)
}
