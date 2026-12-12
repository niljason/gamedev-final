fade_s = 0.8
loop_fade_s = 2
screen_fade_s = 30 / game_get_speed(gamespeed_fps)

global.music_transition = false

function make_track(_sound, _volume) {
	return {
		sound: audio_play_sound(_sound, 10, true, 0),
		length: audio_sound_length(_sound),
		volume: _volume,
		mix: 0
	}
}

map_track = make_track(msc_map, 0.6)
combat_track = make_track(msc_combat, 0.1)
event_track = make_track(msc_event, 0.1)

function update_track(_track, _wanted, _out_s) {
	var _frames = game_get_speed(gamespeed_fps)

	if (_wanted) {
		if (audio_is_paused(_track.sound)) {
			audio_resume_sound(_track.sound)
		}
		_track.mix = min(1, _track.mix + 1 / (fade_s * _frames))
	}
	else {
		_track.mix = max(0, _track.mix - 1 / (_out_s * _frames))
	}

	if (_track.mix <= 0) {
		if (!audio_is_paused(_track.sound)) {
			audio_pause_sound(_track.sound)
		}
		return
	}

	var _pos = audio_sound_get_track_position(_track.sound)
	var _edge = clamp(min(_pos, _track.length - _pos) / loop_fade_s, 0, 1)
	audio_sound_gain(_track.sound, _track.volume * _track.mix * _edge, 1000 / _frames)
}