/// @description Insert description here
// You can write your code in this editor

//Mech type
switch(mech_type)
{
	case "activator":
		if (list_add_value = true)
		{
			var act_list = global.mechanism[mech, 1]
			ds_list_add(act_list, self)
			list_add_value = false
		}
		
		//Activating receptors
		if (activated < .18)
		{
			global.mechanism[mech, 3] = false
		}
		else
		{
			global.mechanism[mech, 3] = true
		}
		break
		
	case "receptor":
		if (list_add_value = true)
		{
			var act_list = global.mechanism[mech, 2]
			ds_list_add(act_list, self)
			list_add_value = false
		}
		break
}

//Multi Support
if (m_support)
{
	if (scr_tile_meeting(x - 2, y, "platforms")) image_index = 0
	if (scr_tile_meeting(x, y + 2, "platforms")) image_index = 1
	if (scr_tile_meeting(x + 2, y, "platforms")) image_index = 2
	if (scr_tile_meeting(x, y - 2, "platforms")) image_index = 3
}