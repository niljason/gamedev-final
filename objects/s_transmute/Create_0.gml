// Inherit the parent event
event_inherited();

energy = 2;
name = "Transmute";
targets_single_enemy = true;

card_effects = [
	{
		statuses: [
			{
				name: "strength",
				value: 0,
				targets: {player: false, enemy: true, all_enemies: false},
				
			}
		],
	},
];

before_card_effects = function(_target) {
	if (instance_exists(_target) && _target.hp > 0) {
		obj_player.status_effects.strength += _target.status_effects.siphon
	}
};

text = "Gain Strength equal to Siphon on the enemy. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 1;

	return true;
};
