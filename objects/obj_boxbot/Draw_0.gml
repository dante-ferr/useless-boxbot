/// @description Insert description here
// You can write your code in this editor

draw_self()

if (state != "dead")
{
	//Drawing guns
	if (global.guns)
	{
		draw_sprite(spr_boxbot_gun, image_index, x, y)
	}
	
	//Drawing steam bar
	if (steam < max_steam)
	{
		steam_alpha = lerp(steam_alpha, 1, .2)
	}
	else
	{
		steam_alpha = lerp(steam_alpha, 0, .2)
	}

	var w = 60
	var h = 8
	var bar_color = make_color_rgb(207, 198, 176)
	var bg_color = c_black
	
	var x1 = x - w / 2
	var y1 = y - 30
	var x2 = x1 + (steam * w / max_steam) - 1
	var y2 = y1 + h
	
	//Text
	draw_set_font(fnt_interface)
	draw_set_halign(fa_center)
	draw_text_color(x1 + w / 2, y1 - 12, ds_list_find_value(global.text, 13), bar_color, bar_color, bar_color, bar_color, steam_alpha)
	draw_set_font(fnt_interface)
	draw_set_halign(-1)
	
	//Bar
	draw_set_alpha(steam_alpha)
	draw_rectangle_color(x1 - 1, y1 - 1, x1 + w + 1, y1 + h + 1, bg_color, bg_color, bg_color, bg_color, false)
	draw_rectangle_color(x1, y1, x2, y2, bar_color, bar_color, bar_color, bar_color, false)
	draw_set_alpha(1)
}