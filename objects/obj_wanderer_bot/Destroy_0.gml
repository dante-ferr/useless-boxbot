/// @description Insert description here
// You can write your code in this editor

var expl_number = 6
for (var i = 0; i < expl_number; i ++)
{
	var len = 57.5
	var dir = 360 / expl_number * i
	var xx = x + lengthdir_x(len, dir)
	var yy = y + lengthdir_y(len, dir)
	
	var expl = instance_create_layer(xx, yy, "particles", obj_explosion)
	expl.damage = true
}

repeat(2)
{
	audio_play_sound(snd_explosion, 10, false)
}

instance_create_layer(x, y, "particles", obj_explosion)