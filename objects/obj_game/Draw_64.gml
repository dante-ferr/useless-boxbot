/// @description Insert description here
// You can write your code in this editor

if (room != rm_level_0 && room != rm_menu)
{
	draw_set_font(fnt_interface)
	draw_text_ext(20, 10, ds_list_find_value(global.text, 12), 25, 100)
	draw_set_font(-1)
}

switch(room)
{
	case rm_menu:
		draw_set_font(fnt_interface)
		draw_set_halign(fa_middle)
		draw_text(48, 144, ds_list_find_value(global.text, 16))
		draw_set_halign(-1)
		draw_set_font(-1)
		break
	
	case rm_level_0:
		//Next scene
		if (keyboard_check_pressed(vk_space))
		{
			var next = global.scene[global.current_scene, 2]
			if (next = "scene")
			{
				if (global.current_scene = 3) global.current_level ++
				global.current_scene ++
			}
			else
			{
				room_goto(next)
			}
		}
		
		draw_set_halign(fa_center)
		draw_set_valign(fa_center)
		
		//Scene sprite
		var cam = view_camera[0]
		var cam_w = camera_get_view_width(cam)
		var cam_h = camera_get_view_height(cam)
		
		var xx = cam_w / 2
		var yy = cam_h / 2 - 70
		var image = global.scene[global.current_scene, 0]
		var scale = 3
		
		var sep_bst = sprite_get_width(spr_scenes) / 2 * scale + 8
		
		draw_sprite_ext(spr_scenes, image, xx, yy, scale, scale, 0, c_white, 1)
		
		//Scene text
		var sep_text = 27
		var w_text = 600
		
		draw_set_font(fnt_scenes)
		draw_set_valign(fa_top)
		draw_text_ext(xx, yy + sep_bst, global.scene[global.current_scene, 1], sep_text, w_text)
		
		draw_set_halign(-1)
		draw_set_valign(-1)
		
		//Space key
		draw_set_font(fnt_interface)
		draw_text_ext(cam_w - 300, cam_h - 40, ds_list_find_value(global.text, 11), sep_text, 500)
		draw_set_font(-1)
		break
}