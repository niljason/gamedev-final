event_inherited();

max_hp = 40;
hp = max_hp;

moveset = [
	{flames_of_hell: true},
	{attack: {damage: 3, hits: 5}}, 
	{attack: {damage: 10, hits: 1}},
];

function apply_flames_of_hell() {
	obj_player.flames_of_hell_active = true
	obj_player.status_effects.flames_of_hell = 1
	array_shift(moveset)
}