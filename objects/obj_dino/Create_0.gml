//Setup Variables

//Internals
alarm[0] = 1 + random(room_speed);      //Start alarm for attacking player
image_speed = 0.8;                      //Image speed
image_xscale = 0.6 + random(0.4);       //Set a random scale to add variety
image_yscale = image_xscale;            //Set the yscale to match

//Special vars
mass = sprite_width * sprite_height;        //Fake "mass" for collisions
go = false;                                 //Controller
spd = 1.5 + random(0.3);                      //Movement speed
hp = 6;   //Health points
dmg = floor(image_xscale * 5);              //Damage the enemy does to the player

//Check where the enemy has been created and get the points 
//of entrance into the room for it..
if x < 0
{
xx = 16;
yy = 176 + random(128);
}
else
{
if x > room_width
    {
    xx = room_width - 16;
    yy = 176 + random(128);
    }
}

if y < 0
{
xx = 256 + random(160);
yy = 16;
}
else
{
if y > room_height
    {
    xx = 256 + random(160);
    yy = room_height - 16;
    }
}



