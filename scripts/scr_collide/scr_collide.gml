///@arg x
///@arg y
///@arg obj

collide = false
for (var i = 0; i < array_length_1d(argument2); i ++)
{
	var collide_obj = instance_place(argument0, argument1, argument2[i])
	if (collide_obj != noone && collide_obj != dad)
	{
		collide = true
	}
}

if (collide = true || scr_tile_meeting(argument0, argument1, "platforms"))
{
	return true
}
else
{
	return false
}