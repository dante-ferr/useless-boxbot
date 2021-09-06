/// @description Insert description here
// You can write your code in this editor

if (target != noone)
{
	target_x = target.x
	target_y = target.y
}
else
{
	target_x = 0
	target_y = 0
}
x = lerp(x, target_x, aprox)
y = lerp(y, target_y, aprox)