function print(str) {
	show_debug_message(str);
}

function reset() {
	with (all) {
		instance_destroy();
	}
	room_goto(rm_main);
}

function hover() {
	var _mouse_x_gui = device_mouse_x_to_gui(0);
	var _mouse_y_gui = device_mouse_y_to_gui(0);
	return position_meeting(_mouse_x_gui, _mouse_y_gui, id);
}

function draw_status_icons(_status_effects, _center_x, _top_y) {
	var _status_icons = {
		block: spr_block,
		weak: spr_weak,
		vulnerable: spr_vuln,
		stunned: spr_stun,
		siphon: spr_siphon,
		ritual: spr_ritual,
		freeze: spr_freeze,
		shackled: spr_shackle,
		sharpen: spr_sharpen,
		flames_of_hell: spr_flames_of_hell,
		extra_turn: spr_extra_turn,
	};
	var _status_names = ["block", "weak", "vulnerable", "stunned", "siphon", "ritual", "freeze", "shackled", "sharpen", "flames_of_hell", "extra_turn"];
	var _active_status_names = [];

	for (var i = 0; i < array_length(_status_names); i++) {
		var _status_name = _status_names[i];
		if (struct_exists(_status_effects, _status_name) && _status_effects[$ _status_name] > 0) {
			array_push(_active_status_names, _status_name);
		}
	}

	// 32px icon + gap + room for a three-digit stack count.
	var _status_item_width = 64;
	var _status_start_x = _center_x - array_length(_active_status_names) * _status_item_width / 2;
	for (var i = 0; i < array_length(_active_status_names); i++) {
		var _status_name = _active_status_names[i];
		var _icon = _status_icons[$ _status_name];
		var _icon_x = _status_start_x + i * _status_item_width;

		// Each icon has its own origin; use it to align every icon to the same top-left point.
		draw_sprite(_icon, 0, _icon_x + sprite_get_xoffset(_icon), _top_y + sprite_get_yoffset(_icon));
		draw_text(_icon_x + 36, _top_y + 8, string(_status_effects[$ _status_name]));
	}
}
