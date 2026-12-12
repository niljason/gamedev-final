event_inherited();

max_hp = 45;
hp = max_hp;

// phase = 0 in parent
// update to 1 when enraged

moveset = [
	{cards: {amount: 2, card: a_burn_card, where: "discard"}},
	{attack: {damage: 10, hits: 1}}
];

enraged_moveset = [
	{cards: {amount: 2, card: a_burn_card, where: "discard"}, attack: {damage: 3, hits: 2}},
	{
		attack: {damage: 10, hits: 1},
		statuses: [
			{
				name: "strength",
				value: 3,
				targets: {enemy: true, all_enemies: false, player: false},
			}
		],
	},
	{attack: {damage: 10, hits: 2}}
];

function choose_move() {
	if (instance_number(enemy_hellhound) == 1) {
		needs_damage_recalculation = true
		moveset = enraged_moveset
	}
	move_index = (move_index + 1) % array_length(moveset);
}