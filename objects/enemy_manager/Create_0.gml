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
	DEAL,
	WINE,
	PAIN,
	HELPING_HAND,
	GAMBLE,
	COUNT,
}

global.event = ENCOUNTER_EVENT.NONE;
global.event_ending = false
global.enemy_types = [];
global.enemy_instances = [];

// 0 - standard rewards
// 1 - elite rewards
// 2 - boss (end game)
enum ENCOUNTER_REWARD {
	STANDARD,
	ELITE,
	ELITE_EVENT,
	BOSS,
}
global.combat_reward = 0;
combat_state = false;

global.easy_encounter = [
			{boss: [enemy_elder_soul,enemy_injured_soul, enemy_ill_soul, enemy_soul_eater]},
			//{slime_triplets: [enemy_slime, enemy_slime, enemy_slime]},
			//{puff_party: [enemy_warrior_puff, enemy_peasant_puff, enemy_wizard_puff]},
			//{demon_below: [enemy_demon_head]},
			//{poltergeist: [enemy_polter, enemy_geist]}
		];
global.hard_encounter = [
			{wizard_and_fire: [enemy_cursed_brazier, enemy_cursed_brazier, enemy_cursed_brazier, enemy_wizard_puff]},
			{giant_skull: [enemy_giant_skull]},
			{void_portal: [enemy_void_portal]},
			{grove_of_trees: [enemy_bloodroot_tree, enemy_bloodroot_tree, enemy_bloodroot_tree, enemy_bloodroot_tree]},
			{hellhound_duo: [enemy_hellhound, enemy_hellhound]},
			{puff_court: [enemy_warrior_puff, enemy_warrior_puff, enemy_king_puff]}
		];
global.elite_encounter = [
			{duelist: [enemy_duelist, enemy_cover, enemy_cover, enemy_cover]},
			{guardians: [enemy_guardian_1, enemy_guardian_2, enemy_guardian_3]},
			{corrupted_slime: [enemy_corrupted_slime]}
		];
global.boss_encounter = [
			{boss: [enemy_elder_soul,enemy_injured_soul, enemy_ill_soul, enemy_soul_eater]},
]
		
array_shuffle_ext(global.easy_encounter)
array_shuffle_ext(global.hard_encounter)
array_shuffle_ext(global.elite_encounter)
array_shuffle_ext(global.boss_encounter)