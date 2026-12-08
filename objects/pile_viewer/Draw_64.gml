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

draw_card_collection(_cards, get_card_position, hovered_card, 1, viewer_hover_scale);

draw_text(viewer_margin, viewer_margin, "Esc to close");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
