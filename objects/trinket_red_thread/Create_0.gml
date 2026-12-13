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