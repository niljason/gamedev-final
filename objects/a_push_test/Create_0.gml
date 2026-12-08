// Inherit the parent event
event_inherited();
energy = 0;
name = "Push";
atk_val = 10;
push_val = 2;
targets_single_enemy = true
card_effects = [{attack: {damage: atk_val, hits: 1}}, {push: push_val}];

text = $"Deal {card_effects[0].attack.damage} damage. Pull 2.";
base_text = "Deal X damage. Pull 2.";
