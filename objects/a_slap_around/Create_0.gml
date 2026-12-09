// Inherit the parent event
event_inherited();
energy = 1;
name = "Slap Around";
targets_single_enemy = true
damage_per_hit = 3;
hit_count = 3;
card_effects = [{attack: {damage: damage_per_hit, hits: hit_count}}];

text = $"Deal {damage_per_hit} damage {hit_count} times.";
base_text = "Deal X damage 3 times.";

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	hit_count = 4;
	card_effects = [{attack: {damage: damage_per_hit, hits: hit_count}}];
	text = $"Deal {damage_per_hit} damage {hit_count} times.";
	base_text = "Deal X damage 4 times.";

	return true;
};
