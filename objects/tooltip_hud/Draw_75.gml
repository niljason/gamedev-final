draw_set_colour(c_gray);
draw_rectangle(x, y, x + width + 2 * padding, y + height + padding, false);
draw_set_colour(c_white);
draw_set_font(global.game_font);
draw_text_ext(x + padding, y + padding, title_text, separation, width);
draw_set_font(global.small_font);
draw_text_ext(x + padding, y + 2 * separation, description_text, separation, width);
draw_set_font(global.game_font);
