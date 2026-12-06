event_inherited();
sprite_index = spr_end_turn;
pile_width = 128;
pile_height = 128;
hud_x = 0;
hud_y = 128;
gui_right_margin = 144;
gui_y_offset = 200;
hover_blend = false;

end_turn_tooltip = instance_create_depth(0, 0, -1, tooltip_hud);
end_turn_tooltip.reset_text(
	"End Turn",
	"End your turn. Any unspent Energy is lost, then enemies take their turns.",
	noone,
	-1
);
