/// @description Insert description here
// You can write your code in this editor

if (place_meeting(x, y, obj_boxbot))
{
	global.guns = true
	
	//Creating a message
	var message = instance_create_layer(0, 0, "game", obj_message)
	message.text = ds_list_find_value(global.text, 10)
	
	instance_destroy()
}