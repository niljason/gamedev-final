event_inherited();

max_hp = 124;
hp = max_hp;

moveset = [
	{freeze: true},
	{
		shuffle_top: {amount: 1, card: a_blob_card},
	},
	{attack: {damage: 4, hits: 8}}
];

function apply_freeze() {
	obj_player.status_effects.freeze = 1
	array_shift(moveset)
	move_index = 0
	needs_damage_recalculation = true
}