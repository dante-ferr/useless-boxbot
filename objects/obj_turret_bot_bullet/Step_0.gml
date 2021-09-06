/// @description Insert description here
// You can write your code in this editor

if (life <= 0 || scr_collide(x, y, global.collision_objects))
{
	instance_destroy()
}
else
{
	life --
}

if (place_meeting(x, y, obj_boxbot))
{
	obj_boxbot.state = "dead"
}