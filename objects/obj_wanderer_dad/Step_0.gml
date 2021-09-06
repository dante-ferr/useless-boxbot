/// @description Insert description here
// You can write your code in this editor

event_inherited()

//State machine
switch(state)
{
	case "stop":
		image_spd = 0
		scr_animation_lenght(0, 4, true)
		
		hspd = 0
		break
		
	case "moving":
		//Side influence
		hspd = side * spd
		
		//Image
		image_spd = 1
		
		if (scr_collide(x + hspd, y, global.collision_objects) ||
		!scr_collide(x + sign(hspd) * 25, y + 1, global.collision_objects))
		{
			side *= -1
		}
		break
}