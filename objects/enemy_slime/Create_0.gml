event_inherited();

max_hp = 11;
hp = max_hp;

spawn_move = [{stun: true}]
base_moveset = [
	{attack: {damage: 4, hits: 1}},
	{
		statuses: [
			{
				name: "siphon",
				value: 1,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
	{attack: {damage: 9, hits: 1}}
];

moveset = base_moveset

function choose_move() {
	if (spawned) {
		spawned = false
		moveset = base_moveset
		move_index = irandom(array_length(base_moveset) - 1)
	}
	move_index = (move_index + 1) % array_length(moveset);
}