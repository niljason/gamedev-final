function print(str) {
	show_debug_message(string(str));
}

function reset() {
	with (all) {
		instance_destroy();
	}
	move_to_room(rm_main);
}

function hover() {
	return position_meeting(mouse_x, mouse_y, id);
}

function get_status_icon(_status_name) {
	switch (_status_name) {
		case "attack": return spr_attack;
		case "buff": return spr_buff;
		case "debuff": return spr_debuff;
		case "block": return spr_block;
		case "push": return spr_push;
		case "pull": return spr_pull;
		case "stun": return spr_stun;
		case "cards": return spr_status;
		case "strength": return spr_attack;
		case "temp_strength": return spr_attack;
		case "weak": return spr_weak;
		case "vulnerable": return spr_vuln;
		case "stunned": return spr_stun;
		case "siphon": return spr_siphon;
		case "ritual": return spr_ritual;
		case "solomonic_circle": return spr_solomonic_circle;
		case "freeze": return spr_freeze;
		case "shackled": return spr_shackle;
		case "sharpen": return spr_sharpen;
		case "flames_of_hell": return spr_flames_of_hell;
		case "extra_turn": return spr_extra_turn;
		case "next_turn_draw": return spr_extra_draw;
		case "next_turn_ritual": return spr_ritual;
		case "ascension": return spr_ascension;
		case "defiled": return spr_defiled;
		case "linger": return spr_linger;
		case "plague": return spr_plague;
		case "perfect_rite": return spr_perfect_rite;
		case "self_consumption": return spr_self_consumption;
		case "vital": return spr_vital;
		case "leech": return spr_leech;
		case "die": return spr_die;
		case "sunderer": return spr_sunderer;
		case "camouflage": return spr_camouflaged;
		case "sleeping": return spr_sleep;
		case "summon": return spr_summon;
		case "mystery": return spr_mystery;
	}

	return -1;
}

function draw_status_icon_list(_statuses, _center_x, _top_y) {
	var _active_statuses = [];
	for (var i = 0; i < array_length(_statuses); i++) {
		var _status = _statuses[i];
		if (_status.value > 0 && get_status_icon(_status.name) != -1) {
			array_push(_active_statuses, _status);
		}
	}

	// 32px icon + gap + room for a three-digit stack count.
	var _status_item_width = 64;
	var _status_start_x = _center_x - array_length(_active_statuses) * _status_item_width / 2;
	for (var i = 0; i < array_length(_active_statuses); i++) {
		var _status = _active_statuses[i];
		var _icon = get_status_icon(_status.name);
		var _icon_x = _status_start_x + i * _status_item_width;
		var _display_value = string(_status.value);
		if (struct_exists(_status, "display_value")) {
			_display_value = _status.display_value;
		}

		// Each icon has its own origin; use it to align every icon to the same top-left point.
		draw_sprite(_icon, 0, _icon_x + sprite_get_xoffset(_icon), _top_y + sprite_get_yoffset(_icon));
		draw_text(_icon_x + 36, _top_y + 8, _display_value);
	}
}

function draw_status_icons(_status_effects, _center_x, _top_y) {
	var _status_names = ["block", "strength", "temp_strength", "weak", "vulnerable", "stunned", "siphon", "ritual", "solomonic_circle", "next_turn_draw", "next_turn_ritual", "freeze", "shackled", "sharpen", "flames_of_hell", "extra_turn", "camouflage", "ascension", "defiled", "linger", "plague", "perfect_rite", "self_consumption", "vital", "leech", "die", "sunderer"];
	var _statuses = [];

	for (var i = 0; i < array_length(_status_names); i++) {
		var _status_name = _status_names[i];
		if (struct_exists(_status_effects, _status_name) && _status_effects[$ _status_name] > 0) {
			array_push(_statuses, {name: _status_name, value: _status_effects[$ _status_name]});
		}
	}

	draw_status_icon_list(_statuses, _center_x, _top_y);
}

function draw_status_intent_icons(_statuses, _center_x, _top_y) {
	draw_status_icon_list(_statuses, _center_x, _top_y);
}

function weighted_choose(_odds) {
    var _random = irandom_range(1, 100)
    var _sum = 0
    for(var i = 0; i<array_length(_odds); i++) {
        _sum += _odds[i]
        if(_sum >= _random) {
            return i
        }
    }
}
