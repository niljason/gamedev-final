draw_set_colour(c_gray);
draw_rectangle(x - box_offset, y - box_offset, x + width + box_offset, y + height + box_offset, false);
draw_set_colour(c_white);
draw_text_ext(x, y, title_text, 25, width)
draw_text_ext(x, y + 30, description_text, 25, width)