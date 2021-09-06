/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Creating door
if (door = noone)
{
	door = instance_create_layer(x + x_door_pos[type], y + y_door_pos[type], "objects", obj_door)
	door.type = type
	door.dad = self
}

//Image
side = -sign(type - .5)
scr_animation_lenght(0, 4, true)

//Color indicator
ci_x = cixp[type]
ci_y = ciyp[type]

if (image_speed != 0)
{
	if (!audio_is_playing(my_sound))
	{
		my_sound = audio_play_sound(snd_gears, 10, true)
	}
}
else
{
	if (my_sound != noone) audio_stop_sound(my_sound)
}