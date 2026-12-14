event_inherited();

trinket_effect = {}

red_thread_gain = [
	{
		name: "strength",
		value: 2,
		targets: {player: true, enemy: false, all_enemies: false},
	}
]

red_thread_lose = [
	{
		name: "strength",
		value: -2,
		targets: {player: true, enemy: false, all_enemies: false},
	}
]

red_thread_active = false
trinket_title = "Red Thread"
trinket_description = "While below 50% HP in combat, gain 2 Strength."