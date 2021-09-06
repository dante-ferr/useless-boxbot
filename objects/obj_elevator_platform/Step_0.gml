/// @description Insert description here
// You can write your code in this editor

//State machine
switch(state)
{
	case "end":
		dad.image_speed = 0
		image_speed = 0
		
		hspd = 0
		vspd = 0
		if (global.mechanism[dad.mech, 3] = false) state = "to_start"
		break
		
	case "start":
		dad.image_speed = 0
		image_speed = 0
		
		hspd = 0
		vspd = 0
		if (global.mechanism[dad.mech, 3] = true) state = "to_end"
		break
		
	case "to_end":
		dad.image_speed = 1
		image_speed = 1
		if (!position_meeting(x_end_pos, y_end_pos, self))
		{
			var len = spd
			var dir = point_direction(x, y, x_end_pos, y_end_pos)
			hspd = lengthdir_x(len, dir)
			vspd = lengthdir_y(len, dir)
		}
		else state = "end"
		break
		
	case "to_start":
		dad.image_speed = 1
		image_speed = 1
		if (!position_meeting(x_start_pos, y_start_pos, self))
		{
			var len = spd
			var dir = point_direction(x, y, x_start_pos, y_start_pos)
			hspd = lengthdir_x(len, dir)
			vspd = lengthdir_y(len, dir)
		}
		else state = "start"
		break
}

if (image_index < a_start || image_index > a_end) image_index = a_start