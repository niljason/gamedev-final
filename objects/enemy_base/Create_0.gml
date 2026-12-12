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
	sharpen: 0,
	stunned: 0,
	vulnerable: 0,
	sunderer: 0,
	temp_strength: 0
};

phase = 0;
phase_turn = -1
spawned = false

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
hit_flash = 0;

function choose_move() {
	move_index = (move_index + 1) % array_length(moveset);
}
