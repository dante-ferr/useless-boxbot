/// @description Insert description here
// You can write your code in this editor

//Animation
if (image_index < a_start || image_index > a_end)
{
	image_index = a_start
}

image_speed = image_spd

//Collision
my_plat = instance_place(x, y + 2, obj_elevator_platform)
if (my_plat != noone)
{
	plat_hspd = my_plat.hspd
	plat_vspd = my_plat.vspd
}
else
{
	plat_hspd = 0
	plat_vspd = 0
}

//Gravity
if (!t_ground && use_grav)
{
	vspd += grav * weight
}

//Moving box
if (object_index = obj_boxbot)
{
	var box_collide = instance_place_list(x + sign(key_dir) * spd, y, obj_box, box_list, false)
	
	if (box_collide != 0 && box_vspd = 0)
	{
		for (var i = 0; i < ds_list_size(box_list); i ++)
		{
			ds_list_add(b, i)
			spd = box_mov_spd
			var current_box = ds_list_find_value(box_list, i)
			if (instance_exists(current_box))
			{
				current_box.hspd = hspd
				ds_list_add(b, current_box)
				ds_list_delete(box_list, i)
			}
		}
	}
	else
	{
		spd = normal_spd
		for (var i = 0; i < ds_list_size(b); i ++)
		{
			var current_box = ds_list_find_value(b, i)
			if (instance_exists(current_box))
			{
				current_box.hspd = 0
			}
			ds_list_delete(b, i)
		}
	}
}

var bx = instance_place(x, y + 1, obj_box)
if (bx != noone)
{
	box_vspd = bx.plat_vspd
}
else box_vspd = 0

//Damage
if (scr_tile_meeting(x, y, "damage")) state = "dead"

//Collision
scr_collision(global.collision_objects)