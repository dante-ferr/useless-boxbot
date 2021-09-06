/// @description Insert description here
// You can write your code in this editor

var cam_w = camera_get_view_width(view_camera[0])
var cam_h = camera_get_view_height(view_camera[0])

var col = make_color_rgb(64, 38, 60)

draw_set_alpha(alpha)
draw_rectangle_color(0, 0, cam_w, cam_h, col, col, col, col, false)
draw_set_alpha(1)

//Changing alpha
var alpha_change = .05
switch(state)
{
	case 0:
		alpha += alpha_change
		
		if (alpha >= 1)
		{
			state = 1
			room_goto(destiny)
		}
		break
		
	case 1:
		alpha -= alpha_change
		
		if (alpha <= 0)
		{
			persistent = false
			instance_destroy()
		}
		break
}