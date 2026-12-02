// determine what are we hovering over
// a card? or an enemy?

var _hovered_enemy = collision_point(mouse_x, mouse_y, enemy_base, false, false)
var _hovered_card = collision_point(mouse_x, mouse_y, base_card, false, false)

// determine what description boxes we need to show based 
// on card keywords or status numbers
var _status_names = [];

if (_hovered_enemy != noone) {
	// scan the enemy intent? probably make the key intent_attack or something
	
	// look at the enemy's statuses and display the correct values for each
	_status_names = struct_get_names(_hovered_enemy.status_effects)
	var _box_y = _hovered_enemy.y - _hovered_enemy.sprite_height / 2
	var _box_x = _hovered_enemy.x - _hovered_enemy.sprite_width / 2 - 320
	for (var i = 0; i < array_length(_status_names); i++) {
		var _val = struct_get(_hovered_enemy.status_effects, _status_names[i]);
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

			////////////////////////////////////////////////
			///////////  IMPORTANT  //////////////////
			////////////////////////////////////////////////
			// this might overflow to the cards in the hand, so we have to look at the y value of the hand
			// and adjust the x to show the box in another column if there's too many statuses
			// but that's a problem for later
		}
	}
} else if (_hovered_card != noone) {
	// gotta do something different for this one and get the keywords?
	// or just look at the card effects
} else {
	// nothing is getting hovered, so make everything invisible again
	_status_names = struct_get_names(description_instances)
	for (var i = 0; i < array_length(_status_names); i++) {
		struct_get(description_instances, _status_names[i]).visible = false
	}
}