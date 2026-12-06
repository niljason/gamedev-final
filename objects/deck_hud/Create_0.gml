event_inherited();
pile_key = "deck";
pile_label = "Deck";
show_pile_label = false;
show_pile_amount = false;
sprite_index = spr_deck_icon;
image_xscale = 1.5;
image_yscale = 1.5;
pile_width = 128;
pile_height = 128;
hover_blend = false;
gui_right_margin = 144;
gui_top_margin = 48;
hud_x = 0;
hud_y = 0;

deck_tooltip = instance_create_depth(0, 0, -1, tooltip_hud);
deck_tooltip.reset_text(
	"Deck",
	"View every card in your deck.",
	noone,
	-1
);
