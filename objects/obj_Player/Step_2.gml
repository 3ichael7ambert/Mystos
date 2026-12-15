/// @description Shoot
if os_type=os_android
{
//Check for shooting!
if go
{
//Check for mouse button
if vstick_check(1) 
    {
    //Check for the shooting variable
    if c_shoot
        {
        //Setup vars
        var xx, yy, mod_dif;
        c_shoot=false;                                          //Set shoot var to false
        alarm[0] = room_speed/global.shootspeed;                              //Set shoot alarm
        audio_play_sound(snd_GunShoot_Pistol, 0, false);        //Play shot sound
        mod_dif = b_angle + 3 - random(6);                      //Set the random angle for bullet variation
        xx = x + lengthdir_x(50, mod_dif);                      //get the x/y position to create the bullet
        yy = y + lengthdir_y(50, mod_dif);
        instance_create(xx, yy, obj_Flash);                     //Create the muzzle flash
        with (instance_create(xx,yy,obj_Player_Bullet))         //create the bullet
            {
            dir = mod_dif;                                      //Set the bullet directiom
            }
        //Now we will create the bullet casing as a nice special effect
        with (instance_create(x + lengthdir_x(18, b_angle), y + lengthdir_y(18, b_angle), obj_Casing))
            {
            image_index = 0;
            direction = (other.b_angle + 90) - 15 + random(30);
            image_angle = direction - 90;
            }
        }
    }
}
}


if os_type=os_windows
{
if go
{
//Check for mouse button
if mouse_check_button(1) 
    {
    //Check for the shooting variable
    if c_shoot
        {
        //Setup vars
        var xx, yy, mod_dif;
        c_shoot=false;                                          //Set shoot var to false
        alarm[0] = room_speed/global.shootspeed;                              //Set shoot alarm
        audio_play_sound(snd_GunShoot_Pistol, 0, false);        //Play shot sound
        mod_dif = b_angle + 3 - random(6);                      //Set the random angle for bullet variation
        xx = x + lengthdir_x(50, mod_dif);                      //get the x/y position to create the bullet
        yy = y + lengthdir_y(50, mod_dif);
        instance_create(xx, yy, obj_Flash);                     //Create the muzzle flash
        with (instance_create(xx,yy,obj_Player_Bullet))         //create the bullet
            {
            dir = mod_dif;                                      //Set the bullet directiom
            }
        //Now we will create the bullet casing as a nice special effect
        with (instance_create(x + lengthdir_x(18, b_angle), y + lengthdir_y(18, b_angle), obj_Casing))
            {
            image_index = 0;
            direction = (other.b_angle + 90) - 15 + random(30);
            image_angle = direction - 90;
            }                                 
        }
    }
}
}

