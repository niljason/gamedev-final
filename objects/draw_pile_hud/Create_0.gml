event_inherited();
pile_key = "draw";
pile_label = "DRAW";
show_pile_label = false;
show_pile_amount = false;
sprite_index = spr_draw_icon;
image_xscale = 2;
image_yscale = 2;
pile_width = 128;
pile_height = 128;
hover_blend = false;
gui_left_margin = 144;
gui_bottom_margin = 96;
hud_x = pile_width / 2 + gui_left_margin;
hud_y = 0;

draw_pile_tooltip = instance_create_depth(0, 0, -1, tooltip_hud);
draw_pile_tooltip.reset_text(
	"Draw Pile",
	"Cards are drawn from here at the start of your turn.",
	noone,
	-1
);
