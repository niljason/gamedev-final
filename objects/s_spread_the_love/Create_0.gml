// Inherit the parent event
event_inherited();

energy = 1;
name = "Spread the Love";
targets_single_enemy = true;

siphon_amount = 3;
card_effects = [
	{exhaust: true},
];

before_card_effects = function(_target) {
	if (!instance_exists(_target) || _target.hp <= 0) {
		return;
	}

	_target.status_effects.siphon += siphon_amount;
	_target.needs_damage_recalculation = true;
	var _spread_amount = _target.status_effects.siphon;

	for (var i = 0; i < array_length(global.enemy_instances); i++) {
		var _enemy = global.enemy_instances[i];
		if (_enemy != _target && instance_exists(_enemy) && _enemy.hp > 0) {
			_enemy.status_effects.siphon += _spread_amount;
			_enemy.needs_damage_recalculation = true;
		}
	}

	trigger_siphon_reactive_cards();
};

text = "Apply 3 Siphon. Apply Siphon on all other enemies equal to the Siphon on the target. Exhaust.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	siphon_amount = 4;
	text = "Apply 4 Siphon. Apply Siphon on all other enemies equal to the Siphon on the target. Exhaust.";
	base_text = text;

	return true;
};
