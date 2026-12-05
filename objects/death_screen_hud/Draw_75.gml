var _gw = display_get_gui_width()
var _gh = display_get_gui_height()

draw_set_alpha(0.8)
draw_set_colour(c_black)
draw_rectangle(0, 0, _gw, _gh, false)
draw_set_alpha(1)

draw_set_font(global.game_font)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)

draw_set_colour(c_white)
draw_text_transformed(_gw / 2, _gh / 2 - 60, "FAILED", 3, 3, 0)

var _blend = c_white
if(hovered) {
	_blend = c_aqua;
}
if (click_timer > 0) {
	_blend = c_yellow;
}

draw_sprite_ext(sprite_index, 0, hud_x, hud_y, 1, 1, 0, _blend, 1)
draw_set_colour(c_white);
draw_text(hud_x, hud_y, "RETRY")

draw_set_halign(fa_left)
draw_set_valign(fa_top)