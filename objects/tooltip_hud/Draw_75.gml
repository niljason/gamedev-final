draw_set_colour(c_gray);
draw_rectangle(x, y, x + width + 2 * padding, y + height + padding, false);
draw_set_colour(c_dkgray);
draw_rectangle(x, y, x + width + 2 * padding, y + height + padding, true);
draw_rectangle(x + 1, y + 1, x - 1+ width + 2 * padding, y - 1 + height + padding, true);
draw_set_colour(c_white);
draw_set_font(global.game_font);
draw_text_ext(x + padding, y + padding, title_text, separation, width);

if (icon != noone) {
	var _icon_x = x + padding + string_width(title_text) + title_icon_padding;
	var _icon_y = y + padding + max(0, (title_height - sprite_get_height(icon)) / 2);
	draw_sprite(icon, 0, _icon_x + sprite_get_xoffset(icon), _icon_y + sprite_get_yoffset(icon));
}

draw_set_font(global.small_font);
draw_text_ext(x + padding, y + 2 * separation, description_text, separation, width);
draw_set_font(global.game_font);
