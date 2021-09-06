/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Keys
if (global.player_blocked = false)
{
	key_right = keyboard_check(vk_right)
	key_left = keyboard_check(vk_left)

	key_space = keyboard_check(vk_space)
	key_x = keyboard_check(ord("X"))
}
else
{
	key_right = 0
	key_left = 0
	
	key_space = 0
	key_x = 0
}

//Speed
key_dir = (key_right - key_left) * spd

hspd = lerp(hspd, key_dir, slide)

if (key_dir != 0)
{
	//Side
	side = sign(key_dir)
	
	//Spin
	if (sign(key_dir) != side)
	{
		scr_animation_lenght(16, 20, true)
		image_index = a_start
		state = "spinning"
	}
}

//Moving or stopping
if (state = "moving" || state = "stop")
{
	if (hspd < -stop || hspd > stop) state = "moving"
	else state = "stop"
}

//Steam
if (key_space && global.steam && steam > 0)
{
	state = "jumping"
}

if (t_ground)
{
	if (steam < max_steam)
	{
		steam += .8
	}
}

//Guns
if (global.guns = true)
{
	if (timer_create_bullets > 0) timer_create_bullets --
	else
	{
		if (key_x)
		{
			audio_play_sound(snd_gun, 10, false)
			
			var xx = x + side * 8
			var bullets = instance_create_layer(xx, y, layer, obj_boxbot_bullets)
			bullets.hspd = side * bullets.spd
			instance_create_layer(xx, y, layer, obj_little_steam)
			
			hspd = -side * 2
			
			timer_create_bullets = timer_create_bullets_max
		}
	}
}

//State machine
switch(state)
{
	case "stop":
		image_spd = 0
		
		scr_animation_lenght(0, 7, true)
		break
		
	case "moving":
		image_spd = 1
		
		scr_animation_lenght(0, 7, true)
		break
		
	case "flying":
		image_spd = 0
		
		scr_animation_lenght(0, 7, true)
		break
		
	case "spinning":
		image_spd = 1
		
		if (image_index >= a_end) state = "stop"
		break
		
	case "jumping":
		image_spd = 0
		scr_animation_lenght(0, 7, true)
		
		if (!audio_is_playing(snd_steam)) audio_play_sound(snd_steam, 10, false)
		
		vspd -= jump_strength
		steam --
		
		if (timer_create_steam > 0)
		{
			timer_create_steam --
		}
		else
		{
			instance_create_layer(x, y + 8, layer, obj_medium_steam)
			timer_create_steam = timer_create_steam_max
		}
		
		if (steam <= 0 || !key_space)
		{
			audio_stop_sound(snd_steam)
			state = "stop"
		}
		break
		
	case "dead":
		image_spd = 0
		
		global.player_blocked = true
		
		scr_animation_lenght(26, 27, false)
		image_index = a_start
		image_spd = 0
		
		hspd = 0
		vspd = 0
		
		if (create_explosion = true)
		{
			audio_play_sound(snd_explosion, 10, false)
			instance_create_layer(x, y, "particles", obj_explosion)
			create_explosion = false
		}
		
		if (timer_dead > 0) timer_dead --
		else
		{
			global.player_blocked = false
			room_restart()
		}
		break
}