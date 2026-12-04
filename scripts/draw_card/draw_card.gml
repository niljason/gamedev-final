function move_card(endx) {
	x = lerp(x, endx, 0.05);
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
		_card.card_sprite,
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
	// don't set valign because this messes up the spacing of the text when there is wrapping
	// draw_set_valign(fa_middle)
	draw_set_colour(c_white);
	draw_set_alpha(1);
	draw_text_transformed(
		_x - (global.card_width / 2 - 55) * _card.image_xscale,
		_y - (global.card_height / 2) * _card.image_yscale,
		string(_card.energy), _card.image_xscale, _card.image_yscale, 0
	);
	draw_text_transformed(_x, _y - (global.card_height / 2) * _card.image_yscale, _card.name, _card.image_xscale, _card.image_yscale, 0);
	
	// kinda hardcoded value because when the card is hovered, the text wrapping messes up for somet reason
	var _width = (global.card_width - 90)
	if (_card.hovered) {
		_width = _width * 1.5 - 85
	}
	draw_set_font(global.small_font)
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
	draw_set_font(global.game_font)
	draw_set_halign(_previous_halign);
	draw_set_valign(_previous_valign);
	draw_set_colour(_previous_colour);
	draw_set_alpha(_previous_alpha);
}

function draw_card_selection(_selection) {
 	var _previous_halign = draw_get_halign();
	var _previous_valign = draw_get_valign();
	var _previous_colour = draw_get_colour();
	var _previous_alpha = draw_get_alpha();
	
	var _mousex = device_mouse_x_to_gui(0)
	var _mousey = device_mouse_y_to_gui(0)
	
	var _hover_scale = 2.5
	var _scale = 2
	var _w = sprite_get_width(spr_card) * _scale
	var _h = sprite_get_height(spr_card) * _scale
	
	var _gap = 480
	var _startx = room_width/2 - _gap
	var _starty = room_height/2
	
	var _count = array_length(_selection)
	static _card_scales = []
	if (array_length(_card_scales) != _count) {
		_card_scales = array_create(_count, _scale)
	}
	
	for (var i = 0; i < _count; i++) {
		draw_set_font(global.game_font)
		// no instances made
		var _info = get_card_info(_selection[i])
		var _x = _startx + _gap * i 
		
		var _is_hover = point_in_rectangle(
			_mousex, _mousey,
			_x - _w / 2, _starty - _h / 2,
			_x + _w / 2, _starty + _h / 2
		)
		
		if(_is_hover) {
			_card_scales[i] = lerp(_card_scales[i], _hover_scale, 0.2)
			if(mouse_check_button_pressed(mb_left)) {
				add_card(_selection[i])
				
				if(reward_count == 1) {
					reward_state = REWARD_STATE.CARD2
					selection = []
				}
				if(reward_count == 2) {
					global.game_state = GAME_STATE.MAP
					reward_state = REWARD_STATE.NONE
					selection = []
					reward_count = 0
				}
			}
		}
		else {
			_card_scales[i] = lerp(_card_scales[i], _scale, 0.2)
		}
		var _draw_scale = _card_scales[i]
		
		draw_sprite_ext(
			_info.sprite,
			_info.spr_index,
			_x,
			_starty,
			_draw_scale,
			_draw_scale,
			0,
			c_white,
			1
		);		
		
		draw_set_halign(fa_center);
		draw_set_colour(c_white);
		draw_set_alpha(1);
		
		var _top = _x + (_w/2 - 108) * (1 + _draw_scale - _scale)
		draw_text_transformed(
			_top,
			_starty - _h/2 * (1 + _draw_scale - _scale),
			string(_info.energy), _draw_scale, _draw_scale, 0
		);
		draw_text_transformed(_x, _starty - _h/2, _info.name, _draw_scale, _draw_scale, 0);
	
		var _text_width = _w - 90
		draw_set_font(global.small_font)
		draw_text_ext_transformed(
			_top,
			_starty,
			_info.text,
			128,
			_text_width,
			_draw_scale,
			_draw_scale,
			0
		);
	}
	
	draw_set_font(global.game_font)
	draw_set_halign(_previous_halign);
	draw_set_valign(_previous_valign);
	draw_set_colour(_previous_colour);
	draw_set_alpha(_previous_alpha);	
}

// temp just make an instance to get card info
function get_card_info(_obj) {
	var _inst = instance_create_depth(-10000, -10000, 0, _obj);
	var _info = {
		sprite: _inst.card_sprite,
		spr_index: _inst.image_index,
		energy: _inst.energy,
		name: _inst.name,
		text: _inst.text
	}
	instance_destroy(_inst)
	return _info
}