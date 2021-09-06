/// @description Insert description here
// You can write your code in this editor

var sep = 20
var col = make_color_rgb(64, 38, 60)
var w = sprite_width - 80

draw_self()

draw_set_color(col)
draw_set_font(fnt_interface)
draw_set_halign(fa_center)
draw_set_valign(fa_center)
draw_text_ext_transformed(x, y, text, sep, w, image_xscale / 2.1, image_yscale / 2.1, 0)
draw_set_color(c_white)
draw_set_font(-1)
draw_set_halign(-1)
draw_set_valign(-1)