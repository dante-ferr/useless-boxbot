/// @description Insert description here
// You can write your code in this editor

if (room != rm_level_0 && room != rm_menu)
{
	global.player_blocked = false
	room_restart()
}