function move_card(endx, _amount = 0.05) {
	x = lerp(x, endx, _amount);
	if (abs(endx - x) < 0.5) {
		x = endx;
	}
	if (x == endx) {
		state_moving = false;
	}
}

function draw_card_at(_card, _x, _y) {
	var _previous_halign = draw_get_halign();
	var _previous_valign = draw_get_valign();
	var _previous_colour = draw_get_colour();
	var _previous_alpha = draw_get_alpha();

	draw_sprite_ext(
		_card.sprite_index,
		_card.image_index,
		_x,
		_y,
		_card.image_xscale,
		_card.image_yscale,
		_card.image_angle,
		_card.image_blend,
		_card.image_alpha
	);

	draw_set_halign(fa_center);
	draw_set_valign(fa_middle)
	draw_set_colour(c_white);
	draw_set_alpha(1);
	var _text_height = string_height(_card.energy)
	draw_text_transformed(
		_x - (global.card_width / 2 - 55) * _card.image_xscale,
		_y - (global.card_height / 2 - _text_height / 2) * _card.image_yscale,
		string(_card.energy),
		_card.image_xscale,
		_card.image_yscale,
		0
	);
	var _max_text_width = 115
	var _scale = min(1, _max_text_width / string_width(_card.name)) * _card.image_xscale
	draw_text_transformed(
		_x,
		_y - (global.card_height / 2 - _text_height / 2) * _card.image_yscale,
		_card.name,
		_scale,
		_scale,
		0
	);
	// reset valign because this messes up the spacing of the text when there is wrapping
	draw_set_valign(_previous_valign)

	// kinda hardcoded value because when the card is hovered, the text wrapping messes up for somet reason
	var _width = global.card_width - 90;
	if (_card.hovered) {
		_width = _width * 1.5 - 85;
	}
	draw_set_font(global.small_font);
	draw_text_ext_transformed(
		_x,
		_y - (global.card_height / 2 - 130) * _card.image_yscale,
		_card.text,
		25,
		_width,
		_card.image_xscale,
		_card.image_yscale,
		0
	);
	draw_set_font(global.game_font);
	draw_set_halign(_previous_halign);
	draw_set_valign(_previous_valign);
	draw_set_colour(_previous_colour);
	draw_set_alpha(_previous_alpha);
}

function draw_upgrade_preview(_card) {
	if (!pile_viewer.preview_upgrade || !_card.hovered || !can_upgrade(_card)) {
		return;
	}

	var _preview = noone;
	with (_card) {
		_preview = instance_copy(false);
	}
	if (!instance_exists(_preview)) {
		return;
	}
	_preview.visible = false;
	var _apply_preview_upgrade = method(_preview, _preview.apply_upgrade);
	_apply_preview_upgrade();
	if (!instance_exists(_preview)) {
		return;
	}

	draw_card_at(_preview, _card.x, _card.y);
	instance_destroy(_preview);
}
