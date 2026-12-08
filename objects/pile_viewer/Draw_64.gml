if (!is_open) {
	exit;
}

var _cards = get_pile_cards();

draw_set_colour(c_black);
draw_set_alpha(0.75);
// whole screen
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);
draw_set_alpha(1);

var _hovered_card_index = -1;
for (var i = 0; i < array_length(_cards); i++) {
	var _card = _cards[i];
	if (!instance_exists(_card)) {
		continue;
	}

	if (_card == hovered_card) {
		_hovered_card_index = i;
		continue;
	}

	var _position = get_card_position(i);
	draw_card_at(_card, _position.x, _position.y, 1, 1, false);
}

// Draw this last so its larger preview stays legible
if (_hovered_card_index != -1) {
	var _hovered_position = get_card_position(_hovered_card_index);
	draw_card_at(
		hovered_card,
		_hovered_position.x,
		_hovered_position.y,
		viewer_hover_scale,
		viewer_hover_scale,
		true
	);
}

draw_text(viewer_margin, viewer_margin, "Esc to close");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
