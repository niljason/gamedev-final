// Inherit the parent event
event_inherited();

energy = 1;
name = "Soul Snatch";
targets_single_enemy = false;

card_effects = [
	{exhaust: true},
];

before_card_effects = function(_target) {
	var _total_siphon = 0;
	for (var i = 0; i < array_length(global.enemy_instances); i++) {
		var _enemy = global.enemy_instances[i];
		if (instance_exists(_enemy) && _enemy.hp > 0) {
			_total_siphon += _enemy.status_effects.siphon;
		}
	}

	gain_block(_total_siphon * 2);
};

text = "Gain Block equal to double the Siphon on all enemies. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 0;

	return true;
};
