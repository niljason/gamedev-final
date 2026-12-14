global.card_width = 256;
global.card_height = 256;
global.card_offset = -64;
global.input_locked = false;
global.current_encounter = undefined;

// Combat-only enemy aura effects.
global.power_effects = {};

map_built = false

randomize()

global.game_font = font_add("Roboto-Medium.ttf", 18, false, false, 32, 128);
global.small_font = font_add("Roboto-Medium.ttf", 12, false, false, 32, 128);
global.tiny_font = font_add("Roboto-Medium.ttf", 10, false, false, 32, 128);

font_enable_sdf(global.game_font, true);
font_enable_sdf(global.small_font, true);
font_enable_sdf(global.tiny_font, true);

font_enable_effects(
	global.tiny_font,
	true,
	{outlineEnable: true, outlineDistance: 2, outlineColour: c_black}
);

font_enable_effects(
	global.game_font,
	true,
	{outlineEnable: true, outlineDistance: 2, outlineColour: c_black}
);

font_enable_effects(
	global.small_font,
	true,
	{outlineEnable: true, outlineDistance: 1.5, outlineColour: c_black}
);

draw_set_font(global.game_font);

/*
global.trinket_pool = [trinket_chalice, trinket_hourglass, trinket_stuck_sword, 
						trinket_ritual_candle, trinket_red_thread, trinket_cursed_apple,
						trinket_black_scale, trinket_dark_eye
					]
*/
global.trinket_pool = [trinket_cursed_apple, trinket_dark_eye]
array_shuffle_ext(global.trinket_pool)

// add attack, skill, and power tags
var _attacks = [
	a_strike,
	a_bully,
	a_ending_rite,
	a_ghastly_haunt,
	a_haunting_echo,
	a_gust,
	a_intimidating_strike,
	a_lick,
	a_miasma,
	a_overwhelming_power,
	a_possess,
	a_purge,
	a_sacrifice,
	a_scare,
	a_slap_around,
	a_soul_explosion,
	a_summoners_lash

]

for(var i = 0; i<array_length(_attacks); i++) {
	asset_add_tags(_attacks[i], "attack", asset_object)
}

var _skills = [
	a_absorb,
	a_block,
	a_covet,
	a_float,
	a_harvest,
	a_ghostly_barrier,
	a_meat_shield,
	a_prepare,
	a_rites_of_passage,
	a_spook,
	a_summon,
	a_swallow_soul,
	s_cursed_offering,
	s_hells_friend,
	s_profane_offering,
	s_remove_impurities,
	s_sacrifice_body,
	s_soul_snatch,
	s_spread_the_love,
]

for(var i = 0; i<array_length(_skills); i++) {
	asset_add_tags(_skills[i], "skill", asset_object)
}

var _powers = [
	p_ascension,
	p_defiled,
	p_linger,
	p_plague,
	p_perfect_rite,
	p_leech,
	p_self_consumption,
	p_solomonic_circle,
]

for(var i = 0; i<array_length(_powers); i++) {
	asset_add_tags(_powers[i], "power", asset_object)
}

// just gonna leave the tests as manuals
asset_add_tags(a_pull_test, "attack", asset_object)
asset_add_tags(a_push_test, "attack", asset_object)
asset_add_tags(a_oneshot_test, "attack", asset_object)
asset_add_tags(a_draw_test, "skill", asset_object)
asset_add_tags(a_multi_status_test, "skill", asset_object)
asset_add_tags(a_ritual_test, "skill", asset_object)
asset_add_tags(a_siphon_test, "skill", asset_object)
asset_add_tags(a_strength_test, "skill", asset_object)
asset_add_tags(a_weak_test, "skill", asset_object)

scroll_vel = 0
scroll_accel = 16
scroll_max = 64
scroll_fric = 0.25
scroll_min_y = -2150
scroll_max_y = 100
