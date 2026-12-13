function play_hurt_sound(_damage) {
	if (_damage <= 0) {
		return
	}

	if (_damage < 5) {
		audio_play_sound(sfx_hurt_1, 5, false)
	}
	else {
		audio_play_sound(sfx_hurt_2, 5, false)
	}
}

function play_draw_sound(_index, _sound = sfx_card_draw_1) {
	if (_index == 0) {
		audio_play_sound(_sound, 5, false)
		return
	}

	call_later(_index * 0.08, time_source_units_seconds, method({ snd: _sound }, function() {
		audio_play_sound(snd, 5, false)
	}))
}

function ui_sfx_update(_hovered) {
	if (_hovered and !ui_was_hovered) {
		audio_play_sound(sfx_ui_hover, 5, false)
	}
	if (_hovered and mouse_check_button_pressed(mb_left)) {
		audio_play_sound(sfx_ui_click, 5, false)
	}
	ui_was_hovered = _hovered
}

function play_sfx(_sound, _pitch_range = 0.08, _gain_min = 0.85) {
	var _pitch = 1 + random_range(-_pitch_range, _pitch_range)
	var _gain = random_range(_gain_min, 1)
	return audio_play_sound(_sound, 5, false, _gain, 0, _pitch)
}

function play_sfx_variant(_sounds) {
	return play_sfx(_sounds[irandom(array_length(_sounds) - 1)])
}

function play_card_type_sound(_card) {
	if (asset_has_tags(_card.object_index, "attack", asset_object)) {
		play_sfx(sfx_attack, 0.25)
	}
	else if (asset_has_tags(_card.object_index, "skill", asset_object)) {
		play_sfx(sfx_skill, 0.25)
	}
	else if (asset_has_tags(_card.object_index, "power", asset_object)) {
		play_sfx(sfx_power, 0.25)
	}
}