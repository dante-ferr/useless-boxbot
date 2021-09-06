/// @description Insert description here
// You can write your code in this editor

if (!instance_exists(dad)) instance_destroy()

for (var i = 0; i < laser_max_len; i ++)
{
	image_xscale = i
	
	direction = point_direction(x, y, x + lenx, y + leny)
	image_angle = direction
	
	if (position_meeting(x + lenx, y + leny, obj_mirror))
	{
		if (!instance_exists(laser))
		{
			//Creating laser
			laser = instance_create_layer(x, y, layer, obj_laser)
			laser.x = x + lenx
			laser.y = y + leny
			laser.lenx = -lenx
			laser.leny = -leny
		
			laser.dad = self

			laser.laser_max_len = laser_max_len
			laser.laser_damage = laser_damage
		}
		break
	}
	else
	{
		instance_destroy(laser)
		laser = noone
	}
	
	for (var j = 0; j < array_length_1d(global.collision_objects); j ++)
	{
		if (place_meeting(x + lenx, y + leny, global.collision_objects[j]) ||
		scr_tile_meeting(x + lenx, y + leny, "platforms"))
		{
			break
		}
	}
}