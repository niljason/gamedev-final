// Inherit the parent event
event_inherited();
energy = 0;
name = "Push";
text = "Deal X damage. Push 2";
base_text = text
atk_val = 10;
push_val = 2;

card_effects = [{attack: atk_val}, {push: push_val}];
