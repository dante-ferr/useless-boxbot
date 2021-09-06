/// @description Insert description here
// You can write your code in this editor

laser_max_len = 500
reflect = true

//////////////ROOM INSTANCE CHOOSE VARIABLES
laser_damage = false

image_speed = 0

/*
//Image
var sep = 2

if (scr_tile_meeting(x - sep, y + sep, "platforms")) image_index = 1
else if (scr_tile_meeting(x + sep, y + sep, "platforms")) image_index = 3
else if (scr_tile_meeting(x + sep, y - sep, "platforms")) image_index = 5
else if (scr_tile_meeting(x - sep, y - sep, "platforms")) image_index = 7
else
{
	if (scr_tile_meeting(x - sep, y, "platforms")) image_index = 0
	else if (scr_tile_meeting(x, y + sep, "platforms")) image_index = 2
	else if (scr_tile_meeting(x + sep, y, "platforms")) image_index = 4
	else if (scr_tile_meeting(x, y - sep, "platforms")) image_index = 6
}*/

//Creating laser
var laser = instance_create_layer(x, y, layer, obj_laser)
laser.x = x + 16
laser.y = y + 16
laser.lenx = lengthdir_x(1, image_index * 45)
laser.leny = lengthdir_y(1, image_index * 45)

laser.dad = self

laser.laser_max_len = laser_max_len
laser.laser_damage = laser_damage