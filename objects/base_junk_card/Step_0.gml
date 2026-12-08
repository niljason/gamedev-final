if (!in_hand && !in_card_reward) {
	return;
}

var _prev_hover_state = hovered;
hovered = hover();
if (in_hand && _prev_hover_state != hovered) {
	deck_manager.hand_needs_reposition = true
	
	if (shuffling) {
		if (shuffle_wait > 0) {
			shuffle_wait--
			exit
		}
		var _x = discard_pile_hud.hud_x
		var _y = discard_pile_hud.hud_y
		x = lerp(x, _x, 0.05)
		y = lerp(y, _y, 0.05)
		if (point_distance(x, y, _tx, _ty) < 4) {
			shuffling = false
		}
		exit
	}
}

var _target_scale = 1;
var _current_scale = 1;
if (in_hand) {
	_target_scale = 1.5;
} else if (in_card_reward) {
	_current_scale = 2;
	_target_scale = 2.5;
} else {
	_current_scale = 1;
	_target_scale = 1.2;
}

if (hovered) {
	image_xscale = lerp(image_xscale, _target_scale, 0.9);
	image_yscale = lerp(image_xscale, _target_scale, 0.9);
} else {
	image_xscale = lerp(image_xscale, _current_scale, 0.15);
	image_yscale = lerp(image_yscale, _current_scale, 0.15);
}