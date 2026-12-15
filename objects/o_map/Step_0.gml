if image_index > 29 image_speed = 0;
if pressed = true
{
image_xscale += 0.04;
image_yscale = image_xscale;
image_alpha -= 0.02;
image_speed = 0; 
}

if image_alpha <=0 
{
//lb_load_room(room1);
room_goto(room1);

}

