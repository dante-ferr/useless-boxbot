/// @description Insert description here
// You can write your code in this editor

//Surface recize
var cam_w = camera_get_view_width(view_camera[0])
var cam_h = camera_get_view_height(view_camera[0])
surface_resize(application_surface, cam_w, cam_h)

//Control objects
//Camera
if (instance_exists(obj_boxbot)) 
{
	var cam_target = obj_boxbot
	var ct_x = cam_target.x
	var ct_y = cam_target.y
}
else
{
	var cam_target = noone
	var ct_x = 0
	var ct_y = 0
}

var camera = instance_create_layer(ct_x, ct_y, "game", obj_camera)
camera.target = cam_target

//Variables
var mech_colors =	[make_color_rgb(82, 130, 55), //Green
					make_color_rgb(145, 218, 180), //Light Blue
					make_color_rgb(150, 83, 60), //Red
					make_color_rgb(69, 88, 102)] //Dark blue

//global.mechanism = ds_grid_create(3, 3)

for (var i = 0; i < 4; i ++)
{
	global.mechanism[i, 0] = mech_colors[i]
	global.mechanism[i, 1] = ds_list_create()
	global.mechanism[i, 2] = ds_list_create()
	global.mechanism[i, 3] = false
}
global.ci_size = 4
global.al_size = 3
global.interaction_key = "Z"

global.collision_objects = [obj_collider, obj_door_gears, obj_door, obj_elevator_platform, obj_box]

//Room state machine
switch(room)
{
	case rm_menu:
		room_audio = snd_menu
		break
		
	case rm_level_0:
		room_audio = snd_menu
		
	default:
		room_audio = snd_factory
		break
}

//Audio
if (!audio_is_playing(room_audio))
{
	audio_stop_all()
	audio_play_sound(room_audio, 10, true)
}
else
{
	var sounds = [snd_factory, snd_menu, snd_gun, snd_explosion, snd_gears,
	snd_steam, snd_mech_activated, snd_mech_disabled]
	for (var i = 0; i < array_length_1d(sounds); i ++)
	{
		if (i != room_audio) audio_stop_sound(i)
	}
}