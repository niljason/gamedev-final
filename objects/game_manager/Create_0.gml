global.card_width = 256;
global.card_height = 256;
global.card_offset = -64;
global.input_locked = false;

global.game_font = font_add("Roboto-Medium.ttf", 18, false, false, 32, 128);
font_enable_sdf(global.game_font, true);
font_enable_effects(
	global.game_font,
	true,
	{outlineEnable: true, outlineDistance: 2, outlineColour: c_black}
);

draw_set_font(global.game_font);
