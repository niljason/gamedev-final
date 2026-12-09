if (shuffling) {
	if (shuffle_wait > 0) {
		shuffle_wait--;
		exit;
	}
	var _x = discard_pile_hud.hud_x;
	var _y = discard_pile_hud.hud_y;
	x = lerp(x, _x, 0.05);
	y = lerp(y, _y, 0.05);

	if (point_distance(x, y, _x, _y) < 10) {
		shuffling = false;
		array_push(deck_manager.discard, id)
	}
	exit;
}

event_inherited();