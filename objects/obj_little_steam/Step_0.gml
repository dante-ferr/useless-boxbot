/// @description Insert description here
// You can write your code in this editor

image_alpha -= .02
y -= .825

if (image_index > image_number - 1) image_speed = 0

if (image_alpha <= 0) instance_destroy()