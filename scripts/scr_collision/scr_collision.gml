///@arg obj

//Using elevator platforms
repeat(abs(sign(plat_hspd)))
{
	if (scr_collide(x + sign(plat_hspd), y, argument0) = false)
	{
		x += sign(plat_hspd)
	}
}

repeat(abs(sign(plat_vspd)))
{
	if (scr_collide(x, y + sign(plat_vspd), argument0) = false)
	{
		y += sign(plat_vspd) - 1
	}
}

repeat(abs(sign(box_vspd)))
{
	if (scr_collide(x, y + sign(box_vspd), argument0) = false)
	{
		y += sign(box_vspd) - 1
	}
}

//Collision
repeat(abs(hspd))
{
	var xx = x + sign(hspd)
	var yy = y
	
	if (scr_collide(xx, yy, argument0))
	{
		hspd = 0
	}
	else
	{
		x += sign(hspd)
	}
}
repeat(abs(vspd))
{
	var xx = x
	var yy = y + sign(vspd)
	
	if (scr_collide(xx, yy, argument0))
	{
		vspd = 0
	}
	else
	{
		y += sign(vspd)
	}
}

//Deathing with no space
collide_down = false
collide_top = false
collide_right = false
collide_left = false

for (var i = 0; i < array_length_1d(global.collision_objects); i ++)
{
	var collide_d = instance_place(x, y + 1, global.collision_objects[i])
	if (collide_d != noone && collide_d != dad)
	{
		collide_down = true
	}
	
	var collide_u = instance_place(x, y - 1, global.collision_objects[i])
	if (collide_u != noone && collide_d != dad && collide_u.vspd < 0)
	{
		collide_top = true
	}

	var collide_r = instance_place(x + 1, y, global.collision_objects[i])
	if (collide_r != noone && collide_r != dad)
	{
		collide_right = true
	}
	
	var collide_l = instance_place(x - 1, y, global.collision_objects[i])
	if (collide_l != noone && collide_l != dad)
	{
		collide_left = true
	}
}

if ((collide_down && collide_top) || collide_right && collide_left)
{
	state = "dead"
}