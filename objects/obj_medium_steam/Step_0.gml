/// @description Insert description here
// You can write your code in this editor

image_alpha -= .04

if (image_index >= image_number - 1) image_speed = 0

if (image_alpha <= 0) instance_destroy()

if (damage = true)
{
	if (place_meeting(x, y, obj_boxbot)) obj_boxbot.state = "dead"
}
else
{
	y += .825
}