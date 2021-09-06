/// @description Insert description here
// You can write your code in this editor

//Drawing elevator line
draw_sprite_ext(spr_elevator_line, 0, x_start_pos, y_start_pos,
point_distance(x_start_pos, y_start_pos, x_end_pos, y_end_pos),
1, point_direction(x_start_pos, y_start_pos, x_end_pos, y_end_pos),
c_white, 1)

//Drawing start and end of elevator line
draw_sprite(spr_elevator_line, 1, x_start_pos, y_start_pos)
draw_sprite(spr_elevator_line, 1, x_end_pos, y_end_pos)

draw_self()