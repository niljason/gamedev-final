// Inherit the parent event
event_inherited();
energy = 1;
name = "Scare";
text = "Deal 4 damage. Push 2";
base_text = text

card_effects = [
		{attack: {damage:4, hits: 1}},
	{
		push: 2
	}
];
