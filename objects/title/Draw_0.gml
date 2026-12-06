var _previous_halign = draw_get_halign();
var _previous_valign = draw_get_valign();
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(x, y, "Descent", 4, 4, 0)
draw_set_halign(_previous_halign);
draw_set_valign(_previous_valign);