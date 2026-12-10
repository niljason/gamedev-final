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
	collecting_trinket = true
	array_push(obj_player.trinkets, object_index)
	
	collect_t = 0
	start_x = x
	start_y = y
}