event_inherited();

moveset = [{sunder: true}]

function sunder_block() {
	obj_player.status_effects.block = floor(obj_player.status_effects.block/2)
}