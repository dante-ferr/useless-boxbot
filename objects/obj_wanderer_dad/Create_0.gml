/// @description Insert description here
// You can write your code in this editor

event_inherited()

//States
state = "moving"

//side
randomize()
{
	side = choose(-1, 1)
}

//Speed
spd = 1
hspd = 0
vspd = 0

//Steam
timer_create_steam_max = 25
timer_create_steam = timer_create_steam_max