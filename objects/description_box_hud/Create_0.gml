title_text = "Test";
description_text = "If you can see this, then there is a bug. If you can see this, then there is a bug. If you can see this, then there is a bug. ";
text_length = string_length(description_text);
icon = noone;
icon_size = 32;
separation = 16; // distance between each line
width = 320;
draw_set_font(global.small_font);
title_height = string_height_ext(title_text, separation, width)
description_height = string_height_ext(description_text, separation, width)
draw_set_font(global.game_font);
padding = 12; // padding for the box
height = title_height + separation + description_height;
