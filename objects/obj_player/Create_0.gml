max_hp = 66;
hp = max_hp;
hit_flash = 0

x = room_width / 2 - 400;
y = room_height / 2 + 100;

status_effects = {
	block: 0,
	strength: 0,
	siphon: 0,
	weak: 0,
	ritual: 0,
	next_turn_draw: 0,
	next_turn_ritual: 0,
	vulnerable: 0,
	freeze: 0,
	shackled: 0,
	extra_turn: 0,
	flames_of_hell: 0,
	vital: 0
};

weak_at_enemy_turn_start = 0
vulnerable_at_enemy_turn_start = 0
flames_of_hell_active = false
