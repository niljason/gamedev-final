draw_set_colour(c_gray);
draw_rectangle(x, y, x + width + offset, y + height, false);
draw_set_colour(c_white);
draw_text_ext(x + icon_size + offset, y + offset, title_text, separation, width);
draw_text_ext(x + offset, y + offset + separation, description_text, separation, width);
