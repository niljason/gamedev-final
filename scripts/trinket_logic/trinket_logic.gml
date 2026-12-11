function apply_trinket_buff(_trinket, _buff_type) {
	var _effect = _trinket.trinket_effect
	
	// check if combat or game
	if (!struct_exists(_effect, _buff_type)) {
		return
	}
	
	var _buff = struct_get(_effect, _buff_type)
	var _names = struct_get_names(_buff)
	
	
	for (var i = 0; i < array_length(_names); i++) {
		var _name = _names[i]
		var _val = struct_get(_buff, _name)
		
		if (_buff_type == "game_buff") {
			switch (_name) {
				case "max_hp":
					obj_player.max_hp += _val
					obj_player.hp += _val
					break
				// add more trinket effects here
				default:
					print("error bugged trinket buff (gamebuff)" + _name)
					break
			}
		} 
		else if (_buff_type == "combat_buff") {
			for (var i = 0; i < array_length(_buff); i++) {
				if (struct_exists(_buff[i], "statuses")) {
					// trinkets can't click a target, so "enemy" means a random living enemy
					apply_statuses(_buff[i].statuses, random_living_enemy(), true)
				}
			}
		}
	}
}