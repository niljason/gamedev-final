// Inherit the parent event
event_inherited();
energy = 1;
atk_val = 100;
name = "Oneshot...";

card_effects = [{attack: {damage: atk_val, hits: 1}}];

text = $"Deal {card_effects[0].attack.damage} damage";
base_text = "Deal X damage";
