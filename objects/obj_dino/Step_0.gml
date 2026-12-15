//Attack the player!
if go and distance_to_object(obj_Player) > 0
{
mp_potential_step(global.Player_x, global.Player_y, spd, false);
image_speed =1;
sprite_index = spr_dino;
}
else if go and distance_to_object(obj_Player) < 1
{
image_speed = 0.5;
sprite_index = spr_dinoeat;
}


//Set up the image angle to rotate smoothly.
//Remove this and see what happens!!!
var dd,ts;
dd = ((((point_direction(x, y, global.Player_x, global.Player_y) - image_angle) mod 360) + 540) mod 360) - 180;
image_angle += min(abs(dd), 5) * sign(dd);  


