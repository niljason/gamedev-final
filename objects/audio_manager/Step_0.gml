var _map = false
var _combat = false
var _event = false

if (!global.music_transition) {
	if (room == rm_start) {
		_map = true
	}
	else if (variable_global_exists("game_state")) {
		var _state = global.game_state
		_map = (_state == GAME_STATE.MAP)
		_event = (_state == GAME_STATE.END_BATTLE && global.event != ENCOUNTER_EVENT.NONE)
		_combat = (_state != GAME_STATE.MAP && _state != GAME_STATE.END_BATTLE && _state != GAME_STATE.NOTHING)
	}
}

var _out_s = global.music_transition ? screen_fade_s : fade_s

update_track(map_track, _map, _out_s)
update_track(combat_track, _combat, _out_s)
update_track(event_track, _event, _out_s)