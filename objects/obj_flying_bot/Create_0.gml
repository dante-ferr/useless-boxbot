/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Start and end positions - ROOM CHOOSE
x_start_pos = 0
y_start_pos = 0

x_end_pos = 0
y_end_pos = 0

//Reference
ref = choose(0, 1)

//State
state = "moving"

//Speed
spd = 1
hspd = 0
vspd = 0

use_grav = false

//Start x and y
set_creation_pos = true

image_spd = .75

//Fire
bb_distance = 55

timer_fire_max = 61
timer_fire = timer_fire_max

//Hp
hp = 3