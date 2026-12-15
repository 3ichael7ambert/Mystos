shake=0;
audio_listener_orientation(0,1,0,0,0,1);
LenX = 58;
LenY = 30;
//Initialise GLOBAL variables
scr_Init_Globals();
//////health bar create
//instance_create(0,0,o_hbar);

//Prepare the player sprites
image_speed=0;
image_angle=random(360);

//Set AI target variables
global.Player_x=x;
global.Player_y=y;

//Set up control vars for player object
global.shootspeed = 6;
hp = 100;
go=true;                //For controlling when the player can use the player
spd=3;                  //movement speed
mass=700;               //Mass
f_index=0;              //For the legs animation
f_spd=0.15;             //Animation speed
b_angle=image_angle;    //Body image angle
h_angle=image_angle;    //Head image angle
s_play=true;            //Footsteps sound controller
c_shoot=true;           //Shoot controller
g_shoot = true;         //Grenade controller
timer = room_speed / 4; //Shoot timer (length between shots
g_timer = 0;            //Control grenade distance

phealth = 100;           //player hp

instance_create(x, y, obj_Player_Light);

