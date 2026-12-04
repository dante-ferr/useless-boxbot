/// @description Insert description here
// You can write your code in this editor

text = ds_list_find_value(global.text, txt)

var mouse_on = position_meeting(mouse_x, mouse_y, self)
var mouse_click = mouse_check_button_pressed(mb_left)

if (mouse_on)
{
	image_xscale = lerp(image_xscale, start_xscale + .2, .2)
	image_yscale = lerp(image_yscale, start_yscale + .2, .2)
	
	if (mouse_click)
	{
		#region function
		switch(button_function)
		{
			case "start_level":
				destiny = asset_get_index("rm_level_" + string(global.current_level))
				if (create_t = true)
				{
					var t = instance_create_layer(0, 0, "transition", obj_transition)
					t.destiny = destiny
					create_t = false
				}
				break
						
			case "reset_progress":
				global.current_level = 0
				ini_open("savedata.ini")
				ini_section_delete("variables")
				ini_close()
				
				game_restart()
				break
				
			case "language_english":
				ini_open("savedata.ini")
				ini_write_real("variables", "language", 0)
				ini_close()
				game_restart()
				break
				
			case "language_portuguese":
				ini_open("savedata.ini")
				ini_write_real("variables", "language", 1)
				ini_close()
				game_restart()
				break
		}
		#endregion
	}
}
else
{
	image_xscale = lerp(image_xscale, start_xscale, .2)
	image_yscale = lerp(image_yscale, start_yscale, .2)
}
		
image_alpha = 1