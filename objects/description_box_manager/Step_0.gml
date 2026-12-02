// determine what are we hovering over
// a card? or an enemy?

var _hovered_entity = collision_point(mouse_x, mouse_y, [enemy_base, obj_player], false, false)
var _hovered_card = collision_point(mouse_x, mouse_y, base_card, false, false)

// determine what description boxes we need to show based 
// on card keywords or status numbers
var _status_names = [];

if (_hovered_entity != noone) {
	// reset the visibility so frame perfect hovering on multiple instances in a row doesn't cause weirdness
	_status_names = struct_get_names(description_instances)
	for (var i = 0; i < array_length(_status_names); i++) {
		struct_get(description_instances, _status_names[i]).visible = false
	}
	// scan the enemy intent? probably make the key intent_attack or something
	
	// look at the enemy's statuses and display the correct values for each
	_status_names = struct_get_names(_hovered_entity.status_effects)
	
	// for the player, display the statuses on the right instead
	var _x_direction = -1;
	if (_hovered_entity.object_index == obj_player) {
		_x_direction = 1;
	}
	var _box_width = 340
	var _box_y = _hovered_entity.y - _hovered_entity.sprite_height / 2
	var _box_x = _hovered_entity.x + _x_direction * (_hovered_entity.sprite_width / 2 + 10)
	// if the boxes are going left, then move the boxes left to account for text going right
	if (_x_direction != 1) {
		_box_x -= _box_width
	}
	for (var i = 0; i < array_length(_status_names); i++) {
		var _val = struct_get(_hovered_entity.status_effects, _status_names[i]);
		if (_val == 0) { // don't show statuses they don't have
			continue
		}
		// if we actually have a description for the status effect (mostly cuz it's incomplete rn)
		if (struct_exists(description_instances, _status_names[i])) {
			// now set the x y positions of the instance
			// also change the description to the enemy version
			var _instance = struct_get(description_instances, _status_names[i])
			_instance.x = _box_x
			_instance.y = _box_y

			var _description = struct_get(descriptions, _status_names[i])
			_instance.reset_text(_description.title, _description.description, _description.icon, _val)
			// now increment the y by the height of this instance plus some offset for the next box

			
			_instance.visible = true
			_box_y += _instance.height + 15
			
			// this might overflow to the cards in the hand, so we have to look at the y value of the hand
			// and adjust the x to show the box in another column if there's too many statuses
			if (_box_y >= deck_manager.hand_y) {
				_box_x += _x_direction * _box_width
				_box_y = _hovered_entity.y - _hovered_entity.sprite_height / 2
				_instance.y = _box_y
				_instance.x = _box_x
				_box_y += _instance.height + 15
			}
		}
	}
} else if (_hovered_card != noone) {
	// reset the visibility so frame perfect hovering on multiple instances in a row doesn't cause weirdness
	_status_names = struct_get_names(description_instances)
	for (var i = 0; i < array_length(_status_names); i++) {
		struct_get(description_instances, _status_names[i]).visible = false
	}
	// gotta do something different for this one and get the keywords?
	// or just look at the card effects
	var _effects = _hovered_card.card_effects
	
	var _x_direction = 1
	if (_hovered_card.x > room_width / 2) {
		_x_direction = -1
	}
	var _box_width = 340
	var _box_y = _hovered_card.y - _hovered_card.sprite_height / 2
	// -32 for the part of the sprite that doesn't have anything
	var _box_x = _hovered_card.x + _x_direction * (_hovered_card.sprite_width / 2 - 32)
	// if the boxes are going left, then move the boxes left to account for text going right
	if (_x_direction != 1) {
		_box_x -= _box_width
	}
	
	// currently only accounts for statuses and not other effects like block
	var _statuses = []
	for (var i = 0; i < array_length(_effects); i++) {
		if (struct_exists(_effects[i], "statuses")) {
			_statuses = _effects[i].statuses
		}
	}
	for (var i = 0; i < array_length(_statuses); i++) {
		// if we actually have a description for the status effect (mostly cuz it's incomplete rn)
		if (struct_exists(description_instances, _statuses[i].name)) {
			// now set the x y positions of the instance
			// also change the description to the enemy version
			var _instance = struct_get(description_instances, _statuses[i].name)
			_instance.x = _box_x
			_instance.y = _box_y

			var _description = struct_get(descriptions, _statuses[i].name)
			_instance.reset_text(_description.title, _description.card_description, _description.icon, 0)
			// now increment the y by the height of this instance plus some offset for the next box

			
			_instance.visible = true
			_box_y += _instance.height + 15
			
			// this might overflow to the cards in the hand, so we have to look at the y value of the hand
			// and adjust the x to show the box in another column if there's too many statuses
			if (_box_y >= room_height) {
				_box_x += _x_direction * _box_width
				_box_y = _hovered_entity.y - _hovered_entity.sprite_height / 2
				_instance.y = _box_y
				_instance.x = _box_x
				_box_y += _instance.height + 15
			}
		}
	}
} else {
	// nothing is getting hovered, so make everything invisible again
	_status_names = struct_get_names(description_instances)
	for (var i = 0; i < array_length(_status_names); i++) {
		struct_get(description_instances, _status_names[i]).visible = false
	}
}