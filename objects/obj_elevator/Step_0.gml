/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Type
if (type = "vertical")
{
	a_start = 0
	a_end = 4
}
else
{
	a_start = 5
	a_end = 9
}

//Steam
if (image_speed != 0)
{
	if (timer_create_steam > 0)
	{
		timer_create_steam --
	}
	else
	{
		instance_create_layer(x + 3, y + 9, layer, obj_little_steam)
		timer_create_steam = timer_create_steam_max
	}
	
	if (!audio_is_playing(my_sound)) my_sound = audio_play_sound(snd_gears, 10, true)
}
else
{
	if (my_sound != noone) audio_stop_sound(my_sound)
}

//Platform
if (create_platform)
{
	platform = instance_create_layer(x_start_pos, y_start_pos, "objects", obj_elevator_platform)
	platform.dad = self
	create_platform = false
	
	platform.x_start_pos = x_start_pos
	platform.y_start_pos = y_start_pos

	platform.x_end_pos = x_end_pos
	platform.y_end_pos = y_end_pos
	
	platform.a_start = (platform_frames) * platform_type
	platform.a_end = platform.a_start + platform_frames - 1
}
	
if (image_index < a_start || image_index > a_end) image_index = a_start