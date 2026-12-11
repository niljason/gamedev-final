title_text = "Test";
description_text = "If you can see this, then there is a bug. If you can see this, then there is a bug. If you can see this, then there is a bug. ";
text_length = string_length(description_text);
icon = noone;
icon_size = 32;
title_icon_padding = 8;
separation = 24; // distance between each line
width = 320;
padding = 12; // padding for the box

draw_set_font(global.game_font);
title_height = string_height_ext(title_text, separation, width);
draw_set_font(global.small_font);
description_height = string_height_ext(description_text, separation, width);
draw_set_font(global.game_font);
height = title_height + separation + description_height;
visible = false;

function reset_text(_title, _desc, _icon, _x_val, _y_val = _x_val) {
	title_text = _title;
	icon = _icon;
	description_text = string_replace(_desc, "X", _x_val);
	description_text = string_replace(description_text, "Y ", string(_y_val) + " ");
	text_length = string_length(description_text);
	draw_set_font(global.small_font);
	title_height = string_height_ext(title_text, separation, width);
	description_height = string_height_ext(description_text, separation, width);
	draw_set_font(global.game_font);
	height = padding + title_height + separation + description_height;
}
