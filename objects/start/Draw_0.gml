draw_self()

var _previous_halign = draw_get_halign();
var _previous_valign = draw_get_valign();
var _previous_draw_color = draw_get_colour()
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (hovered) {
	draw_set_colour(c_yellow)
}
draw_text_transformed(x, y, "New Run", image_xscale, image_yscale, 0)
draw_set_halign(_previous_halign);
draw_set_valign(_previous_valign);
draw_set_colour(_previous_draw_color)