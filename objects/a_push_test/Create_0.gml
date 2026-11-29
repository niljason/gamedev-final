// Inherit the parent event
event_inherited();
energy = 0;
name = "Push";
text = "Deal 10 damage. Push 2";
atk_val = 10;
push_val = 2;

card_effects = [{name: "attack", attack: atk_val}, {name: "push", push: push_val}];
