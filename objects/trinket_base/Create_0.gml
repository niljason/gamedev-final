trinket_effect = {}
in_reward = false
hovered = false

collecting_trinket = false
collect_t = 0
collect_speed = 0.01
start_x = x
start_y = y

trinket_y = 32

function add_trinket() {
	in_reward = false
	collecting_trinket = true
	array_push(obj_player.trinkets, id)
	apply_trinket_buff(id, "game_buff")
	
	skip.visible = false
	collect_t = 0
	start_x = x
	start_y = y
}