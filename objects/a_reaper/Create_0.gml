// Inherit the parent event
event_inherited();
energy = 3;
name = "Reaper";
text = "Heal equal to siphon on the target. Exhaust.";
targets_single_enemy = true
card_effects = [{exhaust: true}];


before_card_effects = function(_target) {
    if (instance_exists(_target) && _target.hp > 0) {
        obj_player.hp = min(
            obj_player.max_hp,
            obj_player.hp + _target.status_effects.siphon
        );
    }
};

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 2;

	return true;
};
