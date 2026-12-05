function move_card(endx) {
	x = lerp(x, endx, 0.05);
	if (abs(endx - x) < 0.5) {
		x = endx;
	}
	if (x == endx) {
		state_moving = false;
	}
}

function draw_card_at(_card, _x, _y) {
	var _previous_halign = draw_get_halign();
	var _previous_valign = draw_get_valign();
	var _previous_colour = draw_get_colour();
	var _previous_alpha = draw_get_alpha();

	draw_sprite_ext(
		_card.card_sprite,
		_card.image_index,
		_x,
		_y,
		_card.image_xscale,
		_card.image_yscale,
		_card.image_angle,
		_card.image_blend,
		_card.image_alpha
	);

	draw_set_halign(fa_center);
	// don't set valign because this messes up the spacing of the text when there is wrapping
	// draw_set_valign(fa_middle)
	draw_set_colour(c_white);
	draw_set_alpha(1);
	draw_text_transformed(
		_x - (global.card_width / 2 - 55) * _card.image_xscale,
		_y - (global.card_height / 2) * _card.image_yscale,
		string(_card.energy),
		_card.image_xscale,
		_card.image_yscale,
		0
	);
	draw_text_transformed(
		_x,
		_y - (global.card_height / 2) * _card.image_yscale,
		_card.name,
		_card.image_xscale,
		_card.image_yscale,
		0
	);

	// kinda hardcoded value because when the card is hovered, the text wrapping messes up for somet reason
	var _width = global.card_width - 90;
	if (_card.hovered) {
		_width = _width * 1.5 - 85;
	}
	draw_set_font(global.small_font);
	draw_text_ext_transformed(
		_x,
		_y - (global.card_height / 2 - 130) * _card.image_yscale,
		_card.text,
		25,
		_width,
		_card.image_xscale,
		_card.image_yscale,
		0
	);
	draw_set_font(global.game_font);
	draw_set_halign(_previous_halign);
	draw_set_valign(_previous_valign);
	draw_set_colour(_previous_colour);
	draw_set_alpha(_previous_alpha);
}
