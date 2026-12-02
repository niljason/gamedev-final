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
		card_description: "Gain 1 more Energy per turn for every 10 Ritual you have. If Ritual is over 10, lose 25% of any excess at the end of your turn."
	},
	weak: {
		title: "Weak",
		icon: noone,
		description: "Attacks deal 25% less damage for X turns.",
		card_description: "Weakened enemies deal 25% less damage."
	},
	strength: {
		title: "Strength",
		icon: noone,
		description: "Increases attack damage by X.",
		card_description: "Strength increases attack damage."
	},
	siphon: {
		title: "Siphon",
		icon: noone,
		description: "Decreases attack damage by X. Decrements on attack.",
		card_description: "Siphoned enemies deal decreased attack damage."
	},
	vulnerable: {
		title: "Vulnerable",
		icon: noone,
		description: "Takes 50% more attack damage for X turns.",
		card_description: "Vulnerable enemies take 50% more attack damage."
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
}

description_instances = {}

names = struct_get_names(descriptions);

// create instances for each description
for (var i = 0; i < array_length(names); i++) {
	status_name = names[i]
	var _box = instance_create_depth(x, y, 0, description_box_hud)
	var _title = struct_get(descriptions, status_name).title
	var _desc = struct_get(descriptions, status_name).description
	var _icon = struct_get(descriptions, status_name).icon
	var _x_val = -1
	_box.reset_text(_title, _desc, _icon, _x_val)
	struct_set(description_instances, status_name, _box)
}