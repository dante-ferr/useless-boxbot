/// @description Insert description here
// You can write your code in this editor

//Touching ground?
var tg = false
for (var i = 0; i < array_length_1d(global.collision_objects); i ++)
{
	if (place_meeting(x, y + 1, global.collision_objects[i]))
	{
		tg = true
	}
}

if (tg = true || scr_tile_meeting(x, y + 1, "platforms"))
{
	t_ground = true
}
else
{
	t_ground = false
}