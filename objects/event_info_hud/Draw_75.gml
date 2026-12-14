var _box_w = width + 2 * padding

draw_set_colour(#170d0d)
draw_rectangle(x - padding, y - padding, x + _box_w + padding, y + height + padding, false)
draw_set_colour(#211210)
draw_rectangle(x, y, x + _box_w, y + height, false)
draw_rectangle(x + 1, y + 1, x + _box_w - 1, y + height - 1, true)

draw_set_colour(c_white)
draw_set_valign(fa_top)

draw_set_font(global.game_font)
draw_set_halign(fa_center)
draw_text_ext_transformed(x + _box_w / 2, y + padding, title_text, separation, width / title_scale, title_scale, title_scale, 0)

draw_set_font(global.small_font)
draw_set_halign(fa_left)
draw_text_ext_transformed(x + padding, y + padding + title_height + separation / 2, description_text, separation, width / desc_scale, desc_scale, desc_scale, 0)

draw_set_font(global.game_font)