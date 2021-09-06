/// @description Insert description here
// You can write your code in this editor

//Switching room
if (place_meeting(x, y, obj_boxbot) && stch_room)
{
	if (destiny = noone)
	{
		global.current_level ++
		//Level
		ini_open("savedata.ini")
		ini_write_real("variables", "current_level", global.current_level)
		ini_write_real("variables", "steam", global.steam)
		ini_write_real("variables", "guns", global.guns)
		ini_write_real("variables", "current_scene", global.current_scene)
		ini_close()
	
		//Transition
		var t = instance_create_layer(0, 0, "transition", obj_transition)
		t.destiny = asset_get_index("rm_level_" + string(global.current_level))
	
		stch_room = false
	}
	else
	{
		global.current_scene ++
		room_goto(destiny)
	}
}