// Inherit the parent event
event_inherited();
energy = 1;
name = "Slap Around";

card_effects = [
	{
		attack: {damage:3, hits: 3}
	}
];

text = $"Deal {card_effects[0].attack.damage}x3 damage.";
base_text = "Deal Xx3 damage."