// Inherit the parent event
event_inherited();

energy = 2;
name = "Sacrifice Body";
targets_single_enemy = false;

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
		var _ritual_gained = _target.status_effects.siphon;
		obj_player.status_effects.ritual += _ritual_gained;
		record_player_status_gain("ritual", _ritual_gained);
	}
};

text = "Gain Ritual equal to Siphon and remove all Siphon.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 0;

	return true;
};
