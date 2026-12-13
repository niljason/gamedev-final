// description for enemies/yourself
// card_description for hovering over card
descriptions = {
	block: {
		title: "Block",
		icon: spr_block,
		description: "Prevents damage until next turn.",
		card_description: "Prevents damage until next turn.",
	},
	covered_one: {
		title: "Covered I",
		icon: spr_covered_i,
		description: "The enemy is covered by those in front of them! Takes 20% less damage from attacks.",
		card_description: "The enemy is covered by those in front of them! Takes 20% less damage from attacks.",
	},
	covered_two: {
		title: "Covered II",
		icon: spr_covered_ii,
		description: "The enemy is covered by those in front of them! Takes 40% less damage from attacks.",
		card_description: "The enemy is covered by those in front of them! Takes 20% less damage from attacks.",
	},
	covered_three: {
		title: "Covered III",
		icon: spr_covered_iii,
		description: "The enemy is covered by those in front of them! Takes 60% less damage from attacks.",
		card_description: "The enemy is covered by those in front of them! Takes 20% less damage from attacks.",
	},
	soul_eater: {
		title: "Soul Eater",
		icon: noone,
		description: "Every 3 turns, absorbs the soul in the front.",
		card_description: "Every 3 turns, absorbs the soul in the front.",
	},
	elder_soul: {
		title: "Elder Soul",
		icon: noone,
		description: "Gives The Chained One 5 Strength when absorbed. If destroyed, grants you 3 Strength.",
		card_description: "Gives The Chained One 5 Strength when absorbed. If destroyed, grants you 3 Strength.",
	},
	injured_soul: {
		title: "Injured Soul",
		icon: noone,
		description: "Gives The Chained One 5 an extra move when absorbed. If destroyed, grants you Vital.",
		card_description: "Gives The Chained One 5 an extra move when absorbed. If destroyed, grants you Vital.",
	},
	vital: {
		title: "Vital",
		icon: spr_vital,
		description: "Whenever you play a card, gain 1 block.",
		card_description: "Whenever you play a card, gain 1 block.",
	},
	ill_soul: {
		title: "Ill Soul",
		icon: noone,
		description: "Gives The Chained One more total health when absorbed. If destroyed, heals a third of your health.",
		card_description: "Gives The Chained One more total health when absorbed. If destroyed, heals a third of your health.",
	},
	exhaust: {
		title: "Exhaust",
		icon: noone,
		description: "Goes into the Exhaust pile when played.",
		card_description: "Goes into the Exhaust pile when played.",
	},
	ritual: {
		title: "Ritual",
		icon: spr_ritual,
		description: "Gain 1 more Energy per turn for every 10 Ritual you have. If Ritual is over 10, lose 25% of any excess (X) at the end of your turn.",
		card_description: "Gain 1 more Energy per turn for every 10 Ritual you have. If Ritual is over 10, lose 25% of any excess at the end of your turn.",
	},
	next_turn_draw: {
		title: "Next-turn Draw",
		icon: spr_extra_draw,
		description: "Draw X additional card(s) at the start of your next turn.",
		card_description: "Draws additional cards at the start of your next turn.",
	},
	next_turn_ritual: {
		title: "Next-turn Ritual",
		icon: spr_ritual,
		description: "Gain X Ritual at the start of your next turn.",
		card_description: "Gains Ritual at the start of your next turn.",
	},
	weak: {
		title: "Weak",
		icon: spr_weak,
		description: "Attacks deal 25% less damage for X turns.",
		card_description: "Weakened enemies deal 25% less damage.",
	},
	strength: {
		title: "Strength",
		icon: spr_attack,
		description: "Increases attack damage by X.",
		card_description: "Strength increases attack damage.",
	},
	siphon: {
		title: "Siphon",
		icon: spr_siphon,
		description: "Decreases attack damage by X. Decrements on attack.",
		card_description: "Siphoned enemies deal decreased attack damage.",
	},
	vulnerable: {
		title: "Vulnerable",
		icon: spr_vuln,
		description: "Takes 50% more attack damage for X turns.",
		card_description: "Vulnerable enemies take 50% more attack damage.",
	},
	push: {
		title: "Push",
		icon: spr_push,
		description: "Moves an enemy to the right.",
		card_description: "Moves an enemy to the right.",
	},
	pull: {
		title: "Pull",
		icon: spr_pull,
		description: "Moves an enemy to the left.",
		card_description: "Moves an enemy to the left.",
	},
	freeze: {
		title: "Freeze",
		icon: spr_freeze,
		description: "You no longer discard your hand at the end of your turn. You draw 1 less card at the start of your turn.",
		card_description: "You no longer discard your hand at the end of your turn. You draw 1 less card at the start of your turn.",
	},
	shackled: {
		title: "Shackled",
		icon: spr_shackle,
		description: "You can only play X card(s) per turn. Increases every turn.",
		card_description: "You can only play X card(s) per turn. Increases every turn.",
	},
	extra_turn: { // unused maybe
		title: "Extra turn",
		icon: spr_extra_turn,
		description: "Gives player an Extra Turn when destroyed.",
		card_description: "Gives player an Extra Turn when destroyed.",
	},
	flames_of_hell: {
		title: "Flames of Hell",
		icon: spr_flames_of_hell,
		description: "The first card you play each turn is Exhausted.",
		card_description: "The first card you play each turn is Exhausted.",
	},
	sharpen: {
		title: "Sharpen",
		icon: spr_sharpen,
		description: "The next attack deals X% more damage.",
		card_description: "The next attack deals X% more damage.",
	},
	camouflage: {
		title: "Camouflage",
		icon: spr_camouflaged,
		description: "This enemy is camouflaged. You can't tell them apart!. Loses 1 stack on hit.",
		card_description: "This enemy is camouflaged. You can't tell them apart!. Loses 1 stack on hit.",
	},
	sunderer: {
		title: "Sunderer",
		icon: spr_sunderer,
		description: "Every 4 turns, gains 2 strength whenever you block.",
		card_description: "Every 4 turns, gains 2 strength whenever you block.",
	},
	linger: {
		title: "Linger",
		icon: spr_linger,
		description: "At the start of your turn, apply X Siphon to a random enemy.",
		card_description: "At the start of your turn, apply X Siphon to a random enemy.",
	},
	solomonic_circle: {
		title: "Solomonic Circle",
		icon: spr_solomonic_circle,
		description: "Gain X Ritual at the start of your turn.",
		card_description: "Gain X Ritual at the start of your turn.",
	},
	plague: {
		title: "Plague",
		icon: spr_plague,
		description: "Enemies with Siphon take X% additional damage.",
		card_description: "Enemies with Siphon take X% additional damage.",
	},
	ascension: {
		title: "Ascension",
		icon: spr_ascension,
		description: "At the start of your turn, draw X extra cards if you have over 13 Ritual.",
		card_description: "At the start of your turn, draw X extra cards if you have over 13 Ritual.",
	},
	self_consumption: {
		title: "Self Consumption",
		icon: spr_self_consumption,
		description: "Gain X more Energy per turn. At the start of your turn, apply Y Siphon to yourself.",
		card_description: "Gain X more Energy per turn. At the start of your turn, apply Y Siphon to yourself.",
	},
	defiled: {
		title: "Defiled",
		icon: spr_defiled,
		description: "Whenever you deal unblocked attack damage, apply X Siphon.",
		card_description: "Whenever you deal unblocked attack damage, apply X Siphon.",
	},
	die: {
		title: "Die",
		icon: spr_die,
		description: "At the end of X turn(s), set your HP to 0.",
		card_description: "At the end of the countdown, set your HP to 0.",
	},
	perfect_rite: {
		title: "Perfect Rite",
		icon: spr_perfect_rite,
		description: "Ritual no longer decays.",
		card_description: "Ritual no longer decays.",
	},
	leech: {
		title: "Leech",
		icon: spr_leech,
		description: "Whenever you Siphon, draw X card(s).",
		card_description: "Whenever you Siphon, draw X card(s).",
	},
	temp_strength: {
		title: "Temporary Strength",
		icon: spr_attack,
		description: "Increases attack damage by X this turn.",
		card_description: "Increases attack damage by X this turn.",
	},
};

intent_descriptions = {
	attack: {
		title: "Attacking",
		icon: spr_attack,
		description: "This enemy intends to attack.",
	},
	block: {
		title: "Blocking",
		icon: spr_block,
		description: "This enemy intends to block.",
	},
	buff: {
		title: "Buffing",
		icon: spr_buff,
		description: "This enemy intends to use a buff.",
	},
	debuff: {
		title: "Debuff",
		icon: spr_debuff,
		description: "This enemy intends to debuff you.",
	},
	buff_debuff: {
		title: "Buffing & Debuffing",
		icon: spr_buff,
		description: "This enemy intends to use a buff and debuff you.",
	},
	cards: {
		title: "Status Cards",
		icon: spr_status,
		description: "This enemy intends to put Status cards in your deck.",
	},
	stun: {
		title: "Stunned",
		icon: spr_stun,
		description: "This enemy is stunned this turn!",
	},
	pull: {
		title: "Moving",
		icon: spr_pull,
		description: "This enemy intends to move left.",
	},
	push: {
		title: "Moving",
		icon: spr_push,
		description: "This enemy intends to move right.",
	},
	mystery: { // use this for absorbing conduits/brazier lighting other braziers
		title: "Unknown",
		icon: spr_mystery,
		description: "This enemy's intentions are unknown this turn (not attacking).",
	},
	sleeping: {
		title: "Sleeping",
		icon: spr_sleep,
		description: "This enemy is doing nothing this turn.",
	},
	summon: {
		title: "Summoning",
		icon: spr_summon,
		description: "This enemy is going to summon another enemy.",
	},
};

description_instances = {};
names = struct_get_names(descriptions);

// create instances for each description
for (var i = 0; i < array_length(names); i++) {
	var _status_name = names[i];
	var _box = instance_create_depth(x, y, -100, tooltip_hud);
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
