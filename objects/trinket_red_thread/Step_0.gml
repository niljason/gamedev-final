event_inherited()

if (array_get_index(obj_player.trinkets, id) == -1) {
	exit
}

if (!enemy_manager.combat_state) {
	red_thread_active = false
	exit
}

var _low_hp = obj_player.hp <= obj_player.max_hp / 2

if (_low_hp and !red_thread_active) {
	// dropped to half hp: gain the strength
	apply_statuses(red_thread_gain, noone, true)
	red_thread_active = true
}
else if (!_low_hp and red_thread_active) {
	// healed back above half: take it away again
	apply_statuses(red_thread_lose, noone, true)
	obj_player.status_effects.strength = max(0, obj_player.status_effects.strength)
	red_thread_active = false
}