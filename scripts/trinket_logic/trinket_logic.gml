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
				case "hourglass":
					obj_player.hourglass_active = true
					break
				// add more trinket effects here
				default:
					print("error bugged trinket buff (gamebuff)" + _name)
					break
			}
		} 
		else if (_buff_type == "combat_buff") {
		
			if (struct_exists(obj_player.status_effects, _name)) {
				var _current = struct_get(obj_player.status_effects, _name)
				struct_set(obj_player.status_effects, _name, _current + _val)
			} 
			else {
				print("error bugged trinket buff (combatbuff)" + _name)
			}
		}
	}
}