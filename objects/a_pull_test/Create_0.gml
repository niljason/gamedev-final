// Inherit the parent event
event_inherited();
energy = 0;
name = "Pull";
text = "Deal X damage. Pull 2";
base_text = text
atk_val = 10;
pull_val = 2;

card_effects = [{attack: atk_val}, {pull: pull_val}];
