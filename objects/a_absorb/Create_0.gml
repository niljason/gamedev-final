// Inherit the parent event
event_inherited();

energy = 2;
name = "Absorb";
targets_single_enemy = true;

card_effects = [
	{
		statuses: [
			{
				name: "siphon",
				value: 0,
				remove_all: true,
				targets: {player: false, enemy: true, all_enemies: false},
			}
		],
	},
];

before_card_effects = function(_target) {
	if (instance_exists(_target) && _target.hp > 0) {
		deck_manager.energy_count += _target.status_effects.siphon;
	}
};

text = "Gain Energy equal to Siphon and remove all Siphon.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 1;

	return true;
};
