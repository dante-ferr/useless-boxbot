/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Interaction
var inter_key = keyboard_check_pressed(ord(global.interaction_key))
if (interaction && distance_to_object(obj_boxbot) < inter_dist && inter_key)
{
	var vision_side = [-1, 1]
	
	var boxbot_collide = false
	
	for (var i = 0; i < 2; i ++)
	{
		for (var j = 0; j < inter_dist; j ++)
		{
			var xx = x + j * vision_side[i]
			var yy = y
			
			if (position_meeting(xx, yy, obj_boxbot))
			{
				boxbot_collide = true
				break
			}
			if (scr_collide(xx, yy, global.collision_objects))
			{
				boxbot_collide = false
				break
			}
		}
	}
	
	if (boxbot_collide)
	{
		activated = !activated
		
		if (activated) audio_play_sound(snd_mech_activated, 10, false)
		else audio_play_sound(snd_mech_disabled, 10, false)
	}
}

image_index = activated
global.mechanism[mech, 3] = activated