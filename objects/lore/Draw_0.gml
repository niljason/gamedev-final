draw_self()

var _previous_halign = draw_get_halign();
var _previous_valign = draw_get_valign();
var _previous_draw_color = draw_get_colour()
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (hovered) {
	draw_set_colour(c_yellow)
}
draw_text_transformed(x, y, "Show Lore", image_xscale, image_yscale, 0)

if (showing) {
	draw_set_valign(fa_top);
	draw_set_colour(c_white)
	draw_text_ext(x, y + 30, "You died and went to hell. A dungeon deep in hell is rumored to grant a second life, for those who want to brave its depths. You must descend into that dungeon and face the monstrosities within to return to life.", 25, 400)
}

draw_set_halign(_previous_halign);
draw_set_valign(_previous_valign);
draw_set_colour(_previous_draw_color)