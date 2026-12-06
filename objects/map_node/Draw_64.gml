if (global.game_state != GAME_STATE.MAP) {
	exit;
}

var _prev_count = array_length(prev_node);
if (_prev_count > 0) {
	for (var i = 0; i < _prev_count; i++) {
		var _prev = prev_node[i];
		draw_line_width_colour(x, y, _prev.x, _prev.y, 8, c_white, c_white);
	}
}

draw_self();
