event_inherited();

max_hp = 62;
hp = max_hp;

spawn_move = [{stun: true}]
base_moveset = [
	{
		statuses: [
			{
				name: "weak",
				value: 2,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		]
	},
	{attack :{damage:4, hits:4}},
	{attack :{damage:4, hits:4}}
];

moveset = base_moveset

function choose_move() {
	move_index = (move_index + 1) % array_length(moveset);
	if (spawned) {
		spawned = false
		move_index = 0
		moveset = base_moveset
	}
}