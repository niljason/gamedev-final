print("game manager create")

global.card_width = 256;
global.card_height = 256;
global.card_offset = -64;
global.input_locked = false;
global.current_encounter = undefined

randomize()
build_map()


print("adding fonts")
global.game_font = font_add("Roboto-Medium.ttf", 18, false, false, 32, 128);
global.small_font = font_add("Roboto-Medium.ttf", 12, false, false, 32, 128);
print("fonts added")

font_enable_sdf(global.game_font, true);
font_enable_sdf(global.small_font, true);

font_enable_effects(
	global.game_font,
	true,
	{outlineEnable: true, outlineDistance: 2, outlineColour: c_black}
);

font_enable_effects(
	global.small_font,
	true,
	{outlineEnable: true, outlineDistance: 1, outlineColour: c_dkgray}
);

draw_set_font(global.game_font);

scroll_vel = 0
scroll_accel = 16
scroll_max = 64
scroll_fric = 0.25
scroll_min_y = -1000  
scroll_max_y = 100
