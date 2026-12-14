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
		case "covered_one": return spr_covered_i;
		case "covered_two": return spr_covered_ii;
		case "covered_three": return spr_covered_iii;
		case "camouflage": return spr_camouflaged;
		case "sleeping": return spr_sleep;
		case "summon": return spr_summon;
		case "mystery": return spr_mystery;
		 case "soul_eater": return spr_info
		 case "injured_soul": return spr_soul
		 case "ill_soul": return spr_soul
		 case "elder_soul": return spr_soul
	}

	return -1;
}

function draw_status_icon_list(_statuses, _center_x, _top_y, intents = false) {
	var _active_statuses = [];
	for (var i = 0; i < array_length(_statuses); i++) {
		var _status = _statuses[i];
		if ((_status.value > 0 ||(!is_undefined(_statuses[i].name) and _statuses[i].name == "attack")) && get_status_icon(_status.name) != -1) {
			array_push(_active_statuses, _status);
		}
	}

	// 32px icon + gap
	var _status_item_width = 32 + 2;
	if (intents) {
		_status_item_width = 64
	}
	var _curr_x = _center_x - array_length(_active_statuses) * _status_item_width / 2;
	for (var i = 0; i < array_length(_active_statuses); i++) {
		var _status = _active_statuses[i];
		var _icon = get_status_icon(_status.name);
		var _icon_x = _curr_x;
		var _display_value = string(_status.value);
		if (struct_exists(_status, "display_value")) {
			_display_value = _status.display_value;
		}

		// Each icon has its own origin; use it to align every icon to the same top-left point.
		draw_sprite(_icon, 0, _icon_x + sprite_get_xoffset(_icon), _top_y + sprite_get_yoffset(_icon));
		if (!intents) {
			var _font = draw_get_font()
			draw_set_font(global.tiny_font)
			var num_width = string_width(_display_value);
			var num_height = string_height(_display_value)
			// display number
			draw_text(_icon_x + 32 - num_width, _top_y + 32 - num_height, _display_value);
			draw_set_font(_font)
		} else {
			var num_width = string_width(_display_value);
			var num_height = string_height(_display_value)
			var _valign = draw_get_valign()
			draw_set_valign(fa_middle)
			draw_text(_icon_x + 32 + 2, _top_y + 16, _display_value);
			draw_set_valign(_valign)
			_status_item_width = 32 + 2 + num_width
		}
		_curr_x += _status_item_width
	}
}

function draw_status_icons(_status_effects, _center_x, _top_y, _enemy = noone) {
	var _status_names = ["strength", "temp_strength", "weak", "vulnerable", "stunned", "siphon", "ritual", "solomonic_circle", "next_turn_draw", "next_turn_ritual", "freeze", "shackled", "sharpen", "flames_of_hell", "extra_turn", "camouflage", "ascension", "defiled", "linger", "plague", "perfect_rite", "self_consumption", "vital", "leech", "die", "sunderer", "soul_eater", "injured_soul", "ill_soul", "elder_soul"];
	var _statuses = [];

	for (var i = 0; i < array_length(_status_names); i++) {
		var _status_name = _status_names[i];
		if (struct_exists(_status_effects, _status_name) && _status_effects[$ _status_name] > 0) {
			array_push(_statuses, {name: _status_name, value: _status_effects[$ _status_name]});
		}
	}
	if (instance_exists(_enemy)) {
		var _covered = get_enemy_covered_status(_enemy);
		if (_covered != "") array_push(_statuses, {name: _covered, value: 1, display_value: ""});
	}

	draw_status_icon_list(_statuses, _center_x, _top_y);
}

function get_enemy_covered_status(_enemy) {
	var _position = array_get_index(global.enemy_instances, _enemy);
	if (_position <= 0) return "";
	return "covered_" + ( _position == 1 ? "one" : (_position == 2 ? "two" : "three") );
}

function draw_status_intent_icons(_statuses, _center_x, _top_y) {
	draw_status_icon_list(_statuses, _center_x, _top_y, true);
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
