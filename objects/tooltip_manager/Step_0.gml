// determine what are we hovering over
// a card? or an enemy?

var _hovered_entity = collision_point(
	mouse_x,
	mouse_y,
	[enemy_base, obj_player],
	false,
	false
);
var _hovered_card = collision_point(mouse_x, mouse_y, base_card, false, false);
var _is_reward_card = false;
var _card_center_x = 0;
var _card_center_y = 0;
var _card_width = 0;
var _card_height = 0;

if (_hovered_card != noone) {
	_card_center_x = _hovered_card.x;
	_card_center_y = _hovered_card.y;
	_card_width = _hovered_card.sprite_width;
	_card_height = _hovered_card.sprite_height;
} else {
	// cards are rendered in GUI space, so they do not have a matching
	// world-space collision position for the normal hand-card lookup
	var _reward_viewer = instance_find(card_reward_viewer, 0);
	if (
		instance_exists(_reward_viewer)
		&& _reward_viewer.is_open
		&& instance_exists(_reward_viewer.hovered_card)
	) {
		var _reward_index = array_get_index(_reward_viewer.cards, _reward_viewer.hovered_card);
		if (_reward_index != -1) {
			_hovered_card = _reward_viewer.hovered_card;
			var _reward_position = _reward_viewer.get_card_position(_reward_index);
			_is_reward_card = true;
			_card_center_x = _reward_position.x;
			_card_center_y = _reward_position.y;
			_card_width = global.card_width * _reward_viewer.viewer_hover_scale;
			_card_height = global.card_height * _reward_viewer.viewer_hover_scale;
		}
	}
}

// reset the visibility so frame perfect hovering on multiple instances in a row doesn't cause weirdness
// or if nothing is getting hovered, so make everything invisible again
var _status_names = struct_get_names(description_instances);
for (var i = 0; i < array_length(_status_names); i++) {
	struct_get(description_instances, _status_names[i]).visible = false;
}

var _intent_names = struct_get_names(intent_description_instances);
for (var i = 0; i < array_length(_intent_names); i++) {
	struct_get(intent_description_instances, _intent_names[i]).visible = false;
}

var _box_width = 340;
var _x_offset = 8;
var _y_offset = 16;

if (_hovered_entity != noone) {
	// scan the enemy intent? probably make the key intent_attack or something

	// look at the entity's statuses and display the correct values for each
	_status_names = struct_get_names(_hovered_entity.status_effects);

	// display statuses based on x position
	var _x_direction = 1;
	if (_hovered_entity.x > room_width / 2) {
		_x_direction = -1;
	}

	var _box_y = _hovered_entity.y - _hovered_entity.sprite_height / 2;
	var _box_x =
		_hovered_entity.x
		+ _x_direction * (_hovered_entity.sprite_width / 2 + _x_offset);
	// if the boxes are going left, then move the boxes left to account for text going right
	if (_x_direction != 1) {
		_box_x -= _box_width;
	}

	// is this entity an enemy?
	if (object_is_ancestor(_hovered_entity.object_index, enemy_base)) {
		// get the moveset of the enemy
		var _move = _hovered_entity.moveset[_hovered_entity.move_index];
		// if there are statuses, must iterate through status and look at the targets
		var _move_names = struct_get_names(_move);
		for (var i = 0; i < array_length(_move_names); i++) {
			var _move_name = _move_names[i];
			if (_move_name == "statuses") {
				var _targets_player = false;
				var _targets_enemies = false;
				var _targets_both = false;
				for (var j = 0; j < array_length(_move.statuses); j++) {
					var _targets = _move.statuses[j].targets;
					if (_targets.player) {
						_targets_player = true;
					}
					if (_targets.enemy || _targets.all_enemies) {
						_targets_enemies = true;
					}
				}
				_targets_both = _targets_player && _targets_enemies;
				if (_targets_both) {
					_move_name = "buff_debuff";
				} else if (_targets_player) {
					_move_name = "debuff";
				} else if (_targets_enemies) {
					_move_name = "buff";
				}
			}

			if (!struct_exists(intent_description_instances, _move_name)) {
				print("!!!!!!!!!!!!!!!!!");
				print("!!!!!!!!!!!!!!!!!");
				print("!!!!!!!!!!!!!!!!!");
				print(
					"Something is wrong with the move names. Did you forget to remove the 'name' field? or is the moveset name different than what was expected?"
				);
				print("Bad name: " + string(_move_name));
				print("!!!!!!!!!!!!!!!!!");
				print("!!!!!!!!!!!!!!!!!");
				print("!!!!!!!!!!!!!!!!!");
			}

			var _instance = struct_get(intent_description_instances, _move_name);

			_instance.x = _box_x;
			_instance.y = _box_y;

			var _description = struct_get(intent_descriptions, _move_name);
			_instance.reset_text(
				_description.title,
				_description.description,
				_description.icon,
				-1
			);
			// now increment the y by the height of this instance plus some offset for the next box

			_instance.visible = true;
			_box_y += _instance.height + _y_offset;

			// this might overflow to the cards in the hand, so we have to look at the y value of the hand
			// and adjust the x to show the box in another column if there's too many statuses
			if (_box_y >= deck_manager.hand_y - base_card.sprite_height) {
				_box_x += _x_direction * (_box_width + _x_offset);
				_box_y = _hovered_entity.y - _hovered_entity.sprite_height / 2;
				_instance.y = _box_y;
				_instance.x = _box_x;
				_box_y += _instance.height + _y_offset;
			}
		}
	}

	for (var i = 0; i < array_length(_status_names); i++) {
		var _val = struct_get(_hovered_entity.status_effects, _status_names[i]);
		if (_val == 0) {
			// don't show statuses they don't have
			continue;
		}
		// if we actually have a description for the status effect (mostly cuz it's incomplete rn)
		if (struct_exists(description_instances, _status_names[i])) {
			// now set the x y positions of the instance
			// also change the description to the enemy version
			var _instance = struct_get(description_instances, _status_names[i]);
			_instance.x = _box_x;
			_instance.y = _box_y;

			var _description = struct_get(descriptions, _status_names[i]);
			_instance.reset_text(
				_description.title,
				_description.description,
				_description.icon,
				_val
			);
			// now increment the y by the height of this instance plus some offset for the next box

			_instance.visible = true;
			_box_y += _instance.height + _y_offset;

			// this might overflow to the cards in the hand, so we have to look at the y value of the hand
			// and adjust the x to show the box in another column if there's too many statuses
			if (_box_y >= deck_manager.hand_y - base_card.sprite_height) {
				_box_x += _x_direction * (_box_width + _x_offset);
				_box_y = _hovered_entity.y - _hovered_entity.sprite_height / 2;
				_instance.y = _box_y;
				_instance.x = _box_x;
				_box_y += _instance.height + _y_offset;
			}
		}
	}
} else if (_hovered_card != noone && (_hovered_card.in_hand || _is_reward_card)) {
	// look at the card effects
	var _effects = _hovered_card.card_effects;

	var _x_direction = 1;
	if (_card_center_x > display_get_gui_width() / 2) {
		_x_direction = -1;
	}
	var _box_y = _card_center_y - _card_height / 2;
	// -48 for the part of the sprite that doesn't have anything
	var _box_x = _card_center_x + _x_direction * (_card_width / 2 - 48);
	// if the boxes are going left, then move the boxes left to account for text going right
	if (_x_direction != 1) {
		_box_x -= _box_width;
	}

	// currently only accounts for statuses and not other effects like block
	var _statuses = [];
	for (var i = 0; i < array_length(_effects); i++) {
		if (struct_exists(_effects[i], "statuses")) {
			_statuses = _effects[i].statuses;
			for (var j = 0; j < array_length(_statuses); j++) {
				// if we actually have a description for the status effect (mostly cuz it's incomplete rn)
				if (struct_exists(description_instances, _statuses[j].name)) {
					// now set the x y positions of the instance
					// also change the description to the enemy version
					var _instance = struct_get(description_instances, _statuses[j].name);
					_instance.x = _box_x;
					_instance.y = _box_y;

					var _description = struct_get(descriptions, _statuses[j].name);
					_instance.reset_text(
						_description.title,
						_description.card_description,
						_description.icon,
						0
					);
					// now increment the y by the height of this instance plus some offset for the next box

					_instance.visible = true;
					_box_y += _instance.height + _y_offset;

					// might overflow to more than room height and be invisible
					// so adjust the x and go to a new column
					if (_box_y >= room_height) {
						_box_x += _x_direction * (_box_width + _x_offset);
						_box_y = _card_center_y - _card_height / 2;
						_instance.y = _box_y;
						_instance.x = _box_x;
						_box_y += _instance.height + _y_offset;
					}
				}
			}
		} else {
			var _effect_names = struct_get_names(_effects[i]);
			for (var j = 0; j < array_length(_effect_names); j++) {
				if (
					_effect_names[j] == "attack"
					|| _effect_names[j] == "draw"
					|| _effect_names[j] == "heal"
				) {
					continue;
				}
				var _instance = struct_get(description_instances, _effect_names[j]);
				if (!struct_exists(description_instances, _effect_names[j])) {
					print("!!!!!!!!!!!!!!!!!");
					print("!!!!!!!!!!!!!!!!!");
					print("!!!!!!!!!!!!!!!!!");
					print(
						"Something is wrong with the effect names. Is the effect supposed to have a tooltip (attack doesn't)? Did you add a tooltip to tooltip manager?"
					);
					print("Bad name: " + string(_effect_names[j]));
					print("!!!!!!!!!!!!!!!!!");
					print("!!!!!!!!!!!!!!!!!");
					print("!!!!!!!!!!!!!!!!!");
				}

				_instance.x = _box_x;
				_instance.y = _box_y;

				var _description = struct_get(descriptions, _effect_names[j]);
				_instance.reset_text(
					_description.title,
					_description.card_description,
					_description.icon,
					0
				);
				// now increment the y by the height of this instance plus some offset for the next box

				_instance.visible = true;
				_box_y += _instance.height + _y_offset;

				// might overflow to more than room height and be invisible
				// so adjust the x and go to a new column
				if (_box_y >= room_height) {
					_box_x += _x_direction * (_box_width + _x_offset);
					_box_y = _card_center_y - _card_height / 2;
					_instance.y = _box_y;
					_instance.x = _box_x;
					_box_y += _instance.height + _y_offset;
				}
			}
		}
	}
}
