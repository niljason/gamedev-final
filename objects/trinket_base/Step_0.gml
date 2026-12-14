hovered = hover() and (is_undefined(global.selected_card) or global.selected_card!=id)
if(in_reward and hovered and mouse_check_button_pressed(mb_left)) {
	add_trinket()
}

if(collecting_trinket) {
	image_xscale = lerp(image_xscale, 1, 0.05)
	image_yscale = lerp(image_yscale, 1, 0.05)
	
	collect_t = min(collect_t + collect_speed, 1)
	var _t = 1 - power(1 - collect_t, 3)

	var _trinketx = 96 + 72 * (array_length(obj_player.trinkets) - 1)
	x = lerp(start_x, _trinketx, _t)
	y = lerp(start_y, trinket_y, _t)

	y -= sin(_t * pi) * 192

	if (collect_t >= 1) {
		collecting_trinket = false
		with (deck_manager) {
			move_reward_states(-1)
		}
	}
}

var _show_tooltip = hovered
	and !collecting_trinket
	and !(instance_exists(pile_viewer) and pile_viewer.is_open)

if (_show_tooltip) {
	if (!tooltip.visible) {
		tooltip.reset_text(trinket_title, trinket_description, noone, "")
	}

	if (in_reward) {
		tooltip.x = bbox_right + 16
		tooltip.y = bbox_top
	}
	else {
		tooltip.x = bbox_left
		tooltip.y = bbox_bottom + 8
	}

	var _box_w = tooltip.width + 2 * tooltip.padding
	tooltip.x = clamp(tooltip.x, 0, room_width - _box_w)
}

tooltip.visible = _show_tooltip