if (shuffling) {
	if (shuffle_wait > 0) {
		shuffle_wait--;
		exit;
	}
	
	var _x = discard_pile_hud.hud_x;
	var _y = discard_pile_hud.hud_y;
	
	if (to_where != "discard") {
		_x = draw_pile_hud.hud_x;
		_y = draw_pile_hud.hud_y;
	}
	
	x = lerp(x, _x, 0.10);
	y = lerp(y, _y, 0.10);

	if (point_distance(x, y, _x, _y) < 10) {
		if(to_where == "draw") {
			array_push(deck_manager.draw, id)
		} else if (to_where == "top_draw") {
			array_insert(deck_manager.draw, 0, id)
		} else {
			array_push(deck_manager.discard, id)
		}
		shuffling = false;
	}
	exit;
}

event_inherited();