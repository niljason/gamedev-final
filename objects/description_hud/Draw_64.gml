draw_set_colour(c_gray);
draw_rectangle(x - offset, y - offset, x + width + offset, y + height + offset, false);
draw_set_colour(c_white);
draw_text_ext(x, y, title_text, separation, width);
draw_text_ext(x, y + character_size + offset, description_text, separation, width);