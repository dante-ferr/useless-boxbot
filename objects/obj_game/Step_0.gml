/// @description Insert description here
// You can write your code in this editor

//Background
var camera = view_camera[0]

//Backgrounds
if (room != rm_level_0 && room != rm_menu)
{
	//Bg0
	var bg0 = layer_get_id("background_0")
	layer_x(bg0, lerp(0, camera_get_view_x(camera), .2))
	layer_y(bg0, camera_get_view_y(camera) - 100)
		
	//Bg1
	var bg1 = layer_get_id("background_1")
	layer_x(bg1, lerp(0, camera_get_view_x(camera), .5))
	layer_y(bg1, camera_get_view_y(camera) - 100)

	//Bg2
	var bg2 = layer_get_id("background_2")
	layer_x(bg2, lerp(0, camera_get_view_x(camera), .75))
	layer_y(bg2, camera_get_view_y(camera) - 100)

	//Bg3
	var bg3 = layer_get_id("background_3")
	layer_x(bg3, lerp(0, camera_get_view_x(camera), .95))
	layer_y(bg3, camera_get_view_y(camera) - 100)
}