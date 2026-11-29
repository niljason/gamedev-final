max_hp = 20;
hp = max_hp;

moveset = [{attack: {damage: 2, hits: 1}}, {attack: {damage: 1, hits: 1}}];
move_index = 0;
strength = 0;
last_action_turn = -1;

status_effects = {
	block: 0,
	strength: 0,
	siphon: 0,
	weak: 0,
	// unimplemented stuff
	camouflage: 0,
	sharpen: 0,
	stunned: 0,
	vulnerable: 0,
};

state = ENEMY_STATE.IDLE;
enum ENEMY_STATE {
	IDLE,
	PULLED,
	PUSHED,
	DEAD,
}

pulled_x = x - 128;
pushed_x = x + 128;

needs_damage_recalculation = true;
shown_damage = 0;

// value is a struct with damage & hits
// doesn't actually use hits though for display reasons
// this function ONLY calculates the damage, doesn't modify anything
// so siphon needs to be decremented in enemy logic
function calculate_damage(_value) {
	var weakness_mult = 0.75;
	var vulnerable_mult = 1.5;
	var _damage = _value.damage + status_effects.strength - status_effects.siphon;
	if (_damage < 0) {
		_damage = 0;
	}
	if (status_effects.weak > 0) {
		_damage *= weakness_mult;
	}
	if (instance_exists(obj_player) && obj_player.status_effects.vulnerable > 0) {
		_damage *= vulnerable_mult;
	}
	// go through other multiplier effects and only floor at the end
	_damage = floor(_damage);
	return _damage;
}
