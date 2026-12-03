if(global.game_state != GAME_STATE.MAP) {
	draw_self();
	draw_text(x - sprite_width / 2, y - sprite_height / 2 - 48, string(hp) + "/" + string(max_hp));
	draw_text(x - sprite_width / 2, y - sprite_height / 2 - 24, "armor:" + string(status_effects.block));

	var _keys = struct_get_names(status_effects);
	var start_pos = 0;
	for (var i = 0; i < array_length(_keys); i++) {
		var _status = _keys[i];
		if (_status == "block") {
			continue;
		}
		var _val = struct_get(status_effects, _status)
		if (_val > 0) {
			draw_text(
				x - sprite_width / 2,
				y - sprite_height / 2 + 72 + 24 * start_pos,
				string(_keys[i]) + ": " + string(_val)
			);
			start_pos++;
		}
		// display icon and number for future
	}
}
