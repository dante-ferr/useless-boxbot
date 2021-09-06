/// @description Insert description here
// You can write your code in this editor

image_index = type

switch(state)
{
	case "opened":
		hspd = 0
		vspd = 0
		
		dad.image_speed = 0
		if (global.mechanism[dad.mech, 3] = activated) state = "lower"
		break
		
	case "closed":
		dad.image_speed = 0
		if (global.mechanism[dad.mech, 3] = !activated) state = "rise"
		break
		
	case "lower":
		hspd = 0
		vspd = 0
		
		dad.image_speed = 1
		hspd = lengthdir_x(spd, 270 + type * 270)
		vspd = lengthdir_y(spd, 270 + type * 270)
		
		if (!scr_collide(x + sign(hspd), y + sign(vspd), global.collision_objects))
		{
			x += hspd
			y += vspd
		}
		else state = "closed"
		break
		
	case "rise":
		dad.image_speed = 1
		hspd = lengthdir_x(spd, 270 + type * 270)
		vspd = lengthdir_y(spd, 270 + type * 270)
		
		if (!place_meeting(x + sign(hspd) * 32, y + sign(vspd) * 32, obj_door_gears))
		{
			x -= hspd
			y -= vspd
		}
		else state = "opened"
		break
}