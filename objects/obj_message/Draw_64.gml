/// @description Insert description here
// You can write your code in this editor

//Variables
var cam = view_camera[0]

var cam_w = camera_get_view_width(cam)
var cam_h = camera_get_view_height(cam)

var x1 = 0
var y1 = 0
var x2 = x1 + cam_w
var y2 = y1 + cam_h

var col = make_color_rgb(64, 38, 60)

if (rec_alpha < .55 && timer_message > 0)
{
	rec_alpha = lerp(rec_alpha, .6, .2)
}
else
{
	if (timer_message > 0)
	{
		timer_message --
	}
	else
	{
		if (rec_alpha > .05) rec_alpha = lerp(rec_alpha, 0, .2)
		else
		{
			instance_destroy()
			global.player_blocked = false
		}
	}
}

draw_set_alpha(rec_alpha)

//Drawing rectangle
draw_rectangle_color(x1, y1, x2, y2, col, col, col, col, false)

//Drawing_message
draw_set_alpha(rec_alpha + .4)
draw_set_font(fnt_interface)
draw_set_halign(fa_center)
draw_set_valign(fa_center)
draw_text_ext(cam_w / 2, cam_h / 2, text, 15, cam_w / 3.5)
draw_set_font(-1)
draw_set_halign(-1)
draw_set_valign(-1)

draw_set_alpha(1)