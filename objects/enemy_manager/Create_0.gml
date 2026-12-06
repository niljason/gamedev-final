enum ENCOUNTER_DIFFICULTY {
	TEST,
	EVENT,
	EASY,
	HARD,
	ELITE,
	BOSS,
}

enum ENCOUNTER_EVENT {
	NONE,
	CAMPFIRE,
	// build upon
	COUNT,
}

global.event = ENCOUNTER_EVENT.NONE;
global.enemy_types = [];
global.enemy_instances = [];
global.target_enemy = undefined;

// 0 - standard rewards
// 1 - elite rewards
// 2 - boss (end game)
enum ENCOUNTER_REWARD {
	STANDARD,
	ELITE,
	BOSS,
}
global.combat_reward = 0;
combat_state = false;
