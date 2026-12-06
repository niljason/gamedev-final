event_inherited();
pile_key = "discard";
pile_label = "DISCARD";
show_pile_label = false;
show_pile_amount = false;
sprite_index = spr_discard_icon;
image_xscale = 2;
image_yscale = 2;
pile_width = 128;
pile_height = 128;
hover_blend = false;
hud_x = 0;
hud_y = 0;
gui_right_margin = 144;
gui_bottom_margin = 96;

discard_pile_tooltip = instance_create_depth(0, 0, -1, tooltip_hud);
discard_pile_tooltip.reset_text(
	"Discard Pile",
	"Played and discarded cards go here. When your Draw Pile is empty, this pile is shuffled into it.",
	noone,
	-1
);
