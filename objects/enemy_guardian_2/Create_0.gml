event_inherited();

max_hp = 40;
hp = max_hp;

moveset = [
	{flames_of_hell: true},
	{attack: {damage: 3, hits: 5}}, 
	{attack: {damage: 10, hits: 1}},
];

function apply_flames_of_hell() {
	global.power_effects.flames_of_hell = true
	array_shift(moveset)
}