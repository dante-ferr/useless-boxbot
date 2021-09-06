/// @description Insert description here
// You can write your code in this editor

event_inherited()
switch(state)
{
	case "moving":
		scr_animation_lenght(0, 4, true)
		
		if (timer_create_steam > 0) timer_create_steam --
		else
		{
			instance_create_layer(x - 13 * side, y, layer, obj_little_steam)
			timer_create_steam = timer_create_steam_max
		}
		break
}