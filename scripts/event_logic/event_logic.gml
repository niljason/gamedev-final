function accept_handling() {
	switch (global.event) {
		case ENCOUNTER_EVENT.CAMPFIRE:
			with (obj_player) {
				var _heal = floor(max_hp / 3);
				_heal = min(_heal, max_hp - hp);
				hp += _heal;
			}

			end_event();
			break;
	}
}

function decline_handling() {
	if(state) {
		move_reward_states(-1)
		if(deck_manager.reward_count == 2) {
			end_event()	
		}
	}
	else {
		end_event()	
	}
}


function start_event(_event) {
	decline_hud.state = false
	global.game_state = GAME_STATE.END_BATTLE;
	global.event = _event;
}

function end_event() {
	global.event = ENCOUNTER_EVENT.NONE;
	global.game_state = GAME_STATE.MAP;

	with (map_node) {
		y = ystart;
	}
}

function display_event() {
	if(global.event == ENCOUNTER_EVENT.CAMPFIRE) {
		draw_sprite_ext(
		spr_campfire,
		0,
		display_get_gui_width() / 2 + 228,
		display_get_gui_height() / 2,
		2,
		2,
		0,
		c_white,
		1
	);
	}
}

