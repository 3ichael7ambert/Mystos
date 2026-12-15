audio_listener_position(x, y, 0);

//var spd;
//spd=6;
hspeed=vstick_get_xaxis(0)*spd;
vspeed=vstick_get_yaxis(0)*spd;

/* Making the second joystick actually do something.. so yeah, it rotates the player block. */
//if !(vstick_get_xaxis(1)==0 and vstick_get_yaxis(1)==0)
if !(vstick_get_xaxis(1)==1 and vstick_get_yaxis(1)==1) && !os_type = os_windows
{
//b_angle=vstick_get_direction(0);
//h_angle=vstick_get_direction(0);
b_angle=vstick_get_direction(1);
h_angle=vstick_get_direction(1);
}


///Player Movement
if go
{
var i, move_check, h_spd, v_spd;
//Base speed vars
h_spd = 0;
v_spd = 0;
//Check keys
if keyboard_check(global.Up) v_spd -= spd;
if keyboard_check(global.Down) v_spd += spd;
if keyboard_check(global.Right) h_spd += spd;
if keyboard_check(global.Left) h_spd -= spd;
//Now move the instance "virtually" while checking for collisions
//First the horizontal check
for (i = abs(h_spd); i > 0; i -= 1;)
    {
    move_check = sign(h_spd) * i;
    if !place_meeting(x + move_check, y, obj_Wall) {x += move_check; break;} //no collision on full speed so break the loop and move the instance
    if !place_meeting(x + move_check, y - i, obj_Wall) y -= (i / 2);
    if !place_meeting(x + move_check, y + i, obj_Wall) y += (i / 2);  
    }
//The vertical check
for (i = abs(v_spd); i > 0; i -= 1;)
    {
    move_check = sign(v_spd) * i;
    if !place_meeting(x , y + move_check, obj_Wall) {y += move_check; break;}//no collision on full speed so break the loop and move the instance
    if !place_meeting(x - i,y + move_check, obj_Wall) x -= (i / 2);
    if !place_meeting(x + i,y + move_check, obj_Wall) x += (i / 2);
    }
//If we are moving, animate the legs and make footsteps...
if x = xprevious && y = yprevious
    {
    //Stop animating the legs and stop footsteps
    f_index = 0;
    if !s_play audio_stop_sound(snd_Footsteps);
    s_play = true;
    }
else
    {
    //Animate the legs manually
    f_index += f_spd;
    if f_index > 6.5 f_index = -0.5;
    if s_play
        {
        //Loop footsteps
        audio_play_sound(snd_Footsteps, 0, true);
        s_play = false;
        }
    }
//make character point towards mouse

    var dd,ts;
    dd = ((((point_direction(x,y,mouse_x,mouse_y) - h_angle) mod 360) + 540) mod 360) - 180; //get the head rotation
    h_angle += min(abs(dd), 10) * sign(dd);  
    dd = ((((h_angle - b_angle) mod 360) + 540) mod 360) - 180; // Get the body rotation
    ts = abs(dd) / 6;
    if abs(dd) < ts b_angle = h_angle else b_angle += sign(dd) * ts;

}

//Update the player position for the AI
global.Player_x=x;
global.Player_y=y;

if phealth <1 game_restart();

/* */
///screenshake and vibration
if shake>0 shake-=0.1;

if shake>0
{
__view_set( e__VW.XView, 0, __view_get( e__VW.XView, 0 ) + (choose(random(shake), random(-shake) )));
__view_set( e__VW.YView, 0, __view_get( e__VW.YView, 0 ) + (choose(random(shake), random(-shake) )));
//immersion_play_effect(83);
}
else
{
//immersion_stop(); 
}



/* */
/*  */
