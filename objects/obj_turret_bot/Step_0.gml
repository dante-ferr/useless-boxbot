/// @description Insert description here
// You can write your code in this editor

event_inherited()

var bb_collide = false
if (distance_to_object(obj_boxbot < vision_max_distance))
{
	for (var i = 0; i < 2; i ++)
	{
		for (var j = 0; j < vision_max_distance; j ++)
		{
			var xx = x + j * vision_side[i]
			if (scr_collide(xx, y, global.collision_objects))
			{
				break
			}
		
			if (position_meeting(xx, y, obj_boxbot))
			{
				bb_collide = true
				break
			}
		}
	}
	if (bb_collide = true)
	{
		state = "fire"
	}
}

switch(state)
{
	case "moving":
		scr_animation_lenght(0, 7, true)
		break
		
	case "fire":
		scr_animation_lenght(0, 7, true)
		image_spd = 0
		hspd = lerp(hspd, 0, .1)
		
		side = sign(lengthdir_x(1, point_direction(x, y, obj_boxbot.x, obj_boxbot.y)))
		
		if (timer_fire_start > 0)
		{
			timer_fire_start --
		}
		else
		{
			if (timer_fire_end = timer_fire_end_max)
			{
				for (var i = 0; i < bullets; i ++)
				{
					var xx = lengthdir_x(1 * side, 358 + i * 2)
					var yy = lengthdir_y(1* side, 358 + i * 2)
					var bullet = instance_create_layer(x + 18 * side + xx, y + yy, layer, obj_turret_bot_bullet)
					bullet.hspd = xx * bullet.spd
					bullet.vspd = yy * bullet.spd
					
					bullet.dad = self
				}
				audio_play_sound(snd_gun, 10, false)
				instance_create_layer(x + 18 * side, y, layer, obj_little_steam)
				
				hspd = -side * 2.25
			}
			if (timer_fire_end > 0)
			{
				timer_fire_end --
			}
			else
			{
				state = "moving"
				timer_fire_start = timer_fire_start_max
				timer_fire_end = timer_fire_end_max
			}
		}
		break
}