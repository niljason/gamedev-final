event_inherited();

max_hp = 60;
hp = max_hp;

moveset = [
	{attack: {damage: 20, hits: 1}, push: 3},
	{block: 20, pull: 1}, // implement sharpen here
	{
		pull: 1,
		statuses: [
			{
				name: "vulnerable",
				value: 3,
				targets: {enemy: false, all_enemies: false, player: true},
			}
		],
	},
	{pull: 1} // TODO: add sharpen
];


function enemy_sharpen() {
	
}