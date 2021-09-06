/// @description Insert description here
// You can write your code in this editor

//Creating laser
rot = image_index * 45
for (var i = 0; i < laser_max_len; i ++)
{
	var xst = x + 16
	var yst = y + 16
	show_message(x)
	show_message(y)
	draw_sprite_ext(spr_laser, laser_damage, xst, yst, i, 1, rot, c_white, 1)
	laser_tip_x = lengthdir_x(xst + i, rot)
	laser_tip_y = lengthdir_y(yst + i, rot)

	if (position_meeting(laser_tip_x, laser_tip_y, obj_mirror))
	{
		rot += 180
	}
	
	for (var j = 0; j < array_length_1d(global.collision_objects); j ++)
	{
		if (position_meeting(laser_tip_x, laser_tip_y, global.collision_objects[j]) ||
		tilemap_get_at_pixel(layer_tilemap_get_id("platforms"), laser_tip_x, laser_tip_y))
		{
			break
			//var brk = true
		}
		//else var brk = false
	}
	//if (brk = true) break
}
show_message(laser_tip_x)
show_message(laser_tip_y)
draw_self()