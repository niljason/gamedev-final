if (!is_open) {
	exit;
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);
draw_set_alpha(1);

draw_card_collection(cards, get_card_position, hovered_card, card_scale, viewer_hover_scale);

var _skip_position = get_skip_button_position();
draw_sprite_ext(
	spr_selectable,
	0,
	_skip_position.x,
	_skip_position.y,
	skip_button_scale,
	skip_button_scale,
	0,
	c_white,
	1
);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_colour(skip_hovered ? c_yellow : c_white);
draw_text_transformed(_skip_position.x, _skip_position.y, "Skip", skip_button_scale, skip_button_scale, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
