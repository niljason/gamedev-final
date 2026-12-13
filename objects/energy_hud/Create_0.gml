event_inherited();
sprite_index = spr_energy;
radius = 32;
gui_left_margin = 88;
gui_bottom_margin = 216;
hud_x = radius + gui_left_margin;
hud_y = 0;
hud_shape = "circle";

energy_tooltip = instance_create_depth(0, 0, -1, tooltip_hud);
energy_tooltip.reset_text(
	"Energy",
	"Spend Energy to play cards. Any unspent Energy is lost when you end your turn.",
	noone,
	-1
);

ui_sfx = false