/// @description Insert description here
// You can write your code in this editor

var enemy = instance_place(x, y, obj_enemy_dad)
if (enemy != noone)
{
	enemy.hp --
	enemy.flashAlpha = 1
	instance_destroy()
}

life --
if (scr_collide(x, y, global.collision_objects) || life <= 0)
{
	instance_destroy()
}

x += hspd