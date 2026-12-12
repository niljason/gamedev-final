max_hp = 999999;
hp = max_hp;
hit_flash = 0

last_turn_vuln = 0
last_turn_weak = 0

x = room_width / 2 - 400;
y = room_height / 2 + 100;

status_effects = {
	block: 0,
	strength: 0,
	siphon: 0,
	weak: 0,
	ritual: 0,
	solomonic_circle: 0,
	ascension: 0,
	ascension_threshold: 0,
	die: 0,
	die_active: 0,
	defiled: 0,
	linger: 0,
	plague: 0,
	perfect_rite: 0,
	psychopomp: 0,
	self_consumption: 0,
	self_consumption_siphon: 0,
	next_turn_draw: 0,
	next_turn_ritual: 0,
	vulnerable: 0,
	freeze: 0,
	shackled: 0,
	extra_turn: 0,
	flames_of_hell: 0,
	vital: 0,
	hourglass: 0,
	cursed_apple: 0,
	black_scale: 0,
};

cards_played_this_turn = 0
trinkets = []

// track status gains here
turn_status_gains = {};
