/// @description Insert description here
// You can write your code in this editor

event_inherited()

switch(state)
{
	case "dead":
		instance_destroy()
		break
}

if (place_meeting(x, y, obj_boxbot)) obj_boxbot.state = "dead"

if (hp <= 0) state = "dead"