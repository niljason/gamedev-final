// description for enemies/yourself
// card_description for hovering over card
descriptions = {
	block: {
		title: "Block",
		icon: noone,
		description: "Prevents damage until next turn.",
		card_description: "Prevents damage until next turn.",
	},
	ritual: {
		title: "Ritual",
		icon: noone,
		description: "Gain 1 more Energy per turn for every 10 Ritual you have. If Ritual is over 10, lose 25% of any excess (X) at the end of your turn.",
		card_description: "Gain 1 more Energy per turn for every 10 Ritual you have. If Ritual is over 10, lose 25% of any excess at the end of your turn.",
	},
	weak: {
		title: "Weak",
		icon: noone,
		description: "Attacks deal 25% less damage for X turns.",
		card_description: "Weakened enemies deal 25% less damage.",
	},
	strength: {
		title: "Strength",
		icon: noone,
		description: "Increases attack damage by X.",
		card_description: "Strength increases attack damage.",
	},
	siphon: {
		title: "Siphon",
		icon: noone,
		description: "Decreases attack damage by X. Decrements on attack.",
		card_description: "Siphoned enemies deal decreased attack damage.",
	},
	vulnerable: {
		title: "Vulnerable",
		icon: noone,
		description: "Takes 50% more attack damage for X turns.",
		card_description: "Vulnerable enemies take 50% more attack damage.",
	},
	push: {
		title: "Push",
		icon: noone,
		description: "Moves an enemy to the right.",
		card_description: "Moves an enemy to the right.",
	},
	pull: {
		title: "Pull",
		icon: noone,
		description: "Moves an enemy to the left.",
		card_description: "Moves an enemy to the left.",
	},
	freeze: {
		title: "Pull",
		icon: noone,
		description: "Retain your hand at the end of your turn. Draw one less card per turn.",
		card_description: "Retain your hand at the end of your turn. Draw one less card per turn.",
	},
	shackled: {
		title: "Shackled",
		icon: noone,
		description: "You can only play X card(s) per turn. Increases every turn.",
		card_description: "You can only play X card(s) per turn. Increases every turn.",
	},
	extra_turn: {
		title: "Extra turn",
		icon: noone,
		description: "You get an extra turn after this one.",
		card_description: "You get an extra turn after this one.",
	},
	flames_of_hell: {
		title: "Flames of Hell",
		icon: noone,
		description: "The first card you play each turn is Exhausted.",
		card_description: "The first card you play each turn is Exhausted.",
	},
	sharpen: {
		title: "Sharpen",
		icon: noone,
		description: "The next attack deals X% more damage.",
		card_description: "The next attack deals X% more damage.",
	},
	camouflage: {
		title: "Sharpen",
		icon: noone,
		description: "This enemy is camouflaged. Loses 1 stack on hit.",
		card_description: "This enemy is camouflaged. Loses 1 stack on hit.",
	},
};

intent_descriptions = {
	attack: {
		title: "Attacking",
		icon: noone,
		description: "This enemy intends to attack.",
	},
	block: {title: "Blocking", icon: noone, description: "This enemy intends to block."},
	buff: {
		title: "Buffing",
		icon: noone,
		description: "This enemy intends to use a buff.",
	},
	debuff: {
		title: "Debuff",
		icon: noone,
		description: "This enemy intends to debuff you.",
	},
	buff_debuff: {
		title: "Buffing & Debuffing",
		icon: noone,
		description: "This enemy intends to use a buff and debuff you.",
	},
	cards: {
		title: "Status Cards",
		icon: noone,
		description: "This enemy intends to put Status cards in your deck.",
	},
	stun: {
		title: "Stunned",
		icon: noone,
		description: "This enemy is stunned this turn!",
	},
	pull: {title: "Moving", icon: noone, description: "This enemy intends to move left."},
	push: {
		title: "Moving",
		icon: noone,
		description: "This enemy intends to move right.",
	},
};

description_instances = {};
names = struct_get_names(descriptions);

// create instances for each description
for (var i = 0; i < array_length(names); i++) {
	var _status_name = names[i];
	var _box = instance_create_depth(x, y, 0, tooltip_hud);
	var _title = struct_get(descriptions, _status_name).title;
	var _desc = struct_get(descriptions, _status_name).description;
	var _icon = struct_get(descriptions, _status_name).icon;
	var _x_val = -1;
	_box.reset_text(_title, _desc, _icon, _x_val);
	struct_set(description_instances, _status_name, _box);
}

intent_description_instances = {};
intent_names = struct_get_names(intent_descriptions);

for (var i = 0; i < array_length(intent_names); i++) {
	var _intent_name = intent_names[i];
	var _box = instance_create_depth(x, y, 0, tooltip_hud);
	var _title = struct_get(intent_descriptions, _intent_name).title;
	var _desc = struct_get(intent_descriptions, _intent_name).description;
	var _icon = struct_get(intent_descriptions, _intent_name).icon;
	var _x_val = -1;
	_box.reset_text(_title, _desc, _icon, _x_val);
	struct_set(intent_description_instances, _intent_name, _box);
}
