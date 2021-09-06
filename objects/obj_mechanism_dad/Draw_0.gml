/// @description Insert description here
// You can write your code in this editor

draw_self()

//Variables
if (m_support)
{
	var x1 = x + ci_x[image_index]
	var y1 = y + ci_y[image_index]
}
else
{
	var x1 = x + ci_x
	var y1 = y + ci_y
}
var x2 = x1 + global.ci_size
var y2 = y1 + global.ci_size

var col = global.mechanism[mech, 0]

//Ci Color
draw_rectangle_color(x1, y1, x2, y2, col, col, col, col, false)

//Interaction
if (interaction && distance_to_object(obj_boxbot) < inter_dist && room = rm_level_1)
{
	draw_set_font(fnt_interface)
	draw_set_halign(fa_middle)
	draw_text_color(x, y - 32, string(global.interaction_key) + ds_list_find_value(global.text, 8), c_white, c_white, c_white, c_white, 1)
	draw_set_halign(fa_left)
	draw_set_font(-1)
}

//Mech type
switch(mech_type)
{
	case "activator":
		//Variables
		if (m_support)
		{
			var x1 = x + al_x[image_index]
			var y1 = y + al_y[image_index]
		}
		else
		{
			var x1 = x + al_x
			var y1 = y + al_y
		}
		var x2 = x1 + global.al_size
		var y2 = y1 + global.al_size
		var col = make_color_rgb(226, 230, 151)
		
		//Drawing activated light
		draw_set_alpha(activated)
		draw_rectangle_color(x1, y1, x2, y2, col, col, col, col, false)
		draw_set_alpha(1)
		break
}