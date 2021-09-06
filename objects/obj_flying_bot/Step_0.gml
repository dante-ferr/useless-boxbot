/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Start position
if (set_creation_pos = true)
{
	randomize()
	{
		x = random_range(x_start_pos, x_end_pos)
		y = random_range(y_start_pos, y_end_pos)
		set_creation_pos = false
	}
}

//Reference
reference_x = [x_start_pos, x_end_pos]
reference_y = [y_start_pos, y_end_pos]

//Detecting boxbot
if (distance_to_object(obj_boxbot) < bb_distance)
{
	var x1 = x
	var y1 = y
	var x2 = obj_boxbot.x
	var y2 = obj_boxbot.y

	for (var i = 0; i < array_length_1d(global.collision_objects); i ++)
	{
		var col = collision_line(x1, y1, x2, y2, global.collision_objects[i], true, true)
		if (col != noone) break
	}
	if (col = noone)
	{
		state = "fire"
	}
}

//State machine
switch(state)
{
	case "moving":
		image_spd = .75
		scr_animation_lenght(0, 4, true)
		
		var pd = point_direction(x, y, reference_x[ref], reference_y[ref])
		hspd = lengthdir_x(spd, pd)
		vspd = lengthdir_y(spd, pd)
		
		side = sign(lengthdir_x(1, pd))
		
		if (x > reference_x[ref] - 2 && x < reference_x[ref] + 2 &&
		y > reference_y[ref] - 2 && y < reference_y[ref] + 2)
		{
			ref = !ref
		}
		break
		
	case "fire":
		hspd = 0
		vspd = 0
		
		scr_animation_lenght(0, 4, true)
		image_spd = .75
	
		var expl_number = 6
		if (timer_fire > 0) timer_fire --
		else
		{
			for (var i = 0; i < expl_number; i ++)
			{
				var len = bb_distance / 1.25
				var dir = 360 / expl_number * i
				var xx = x + lengthdir_x(len, dir)
				var yy = y + lengthdir_y(len, dir)
			
				var expl = instance_create_layer(xx, yy, "particles", obj_medium_steam)
				expl.image_xscale = 1.25
				expl.image_yscale = 1.25
				expl.image_blend = make_color_rgb(226, 230, 151)
				expl.damage = true
			}
			
			state = "moving"
			timer_fire = timer_fire_max
		}
		break
}

side = sign(ref - .5)