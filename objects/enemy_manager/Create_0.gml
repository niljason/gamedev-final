enum ENCOUNTER_DIFFICULTY {
	TEST,
	EASY,
	HARD,
	ELITE,
	BOSS
}

global.enemy_types = [];
global.enemy_instances = [];
global.target_enemy = undefined;

// 0 - standard rewards
// 1 - elite rewards
// 2 - boss (end game)
enum ENCOUNTER_REWARD {
	STANDARD,
	ELITE,
	BOSS
}
global.combat_reward = 0
combat_state = false