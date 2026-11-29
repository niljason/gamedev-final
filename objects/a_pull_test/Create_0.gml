// Inherit the parent event
event_inherited();
energy = 0;
name = "Pull";
text = "Deal 10 damage. Pull 2";
atk_val = 10;
pull_val = 2;

card_effects = [{name: "attack", attack: atk_val}, {name: "pull", pull: pull_val}];
