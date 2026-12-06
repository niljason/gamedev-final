event_inherited();
pile_key = "exhaust";
pile_label = "EXHAUST";
show_pile_label = false;
show_pile_amount = false;
sprite_index = spr_exhaust_icon;
image_xscale = 2;
image_yscale = 2;
pile_width = 128;
pile_height = 128;
hover_blend = false;
gui_right_margin = 64;
gui_bottom_margin = 216;
hud_x = 0;
hud_y = 0;

exhaust_pile_tooltip = instance_create_depth(0, 0, -1, tooltip_hud);
exhaust_pile_tooltip.reset_text(
	"Exhaust Pile",
	"Exhausted cards are removed from combat and cannot be drawn again this battle.",
	noone,
	-1
);
