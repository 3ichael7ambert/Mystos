//draw_sprite_ext( spr_gun1,1,640,650,1,1,0,-1,1);
if global.gun == 1 
{
//sprite_index = spr_gun1;
draw_sprite_ext( spr_gun1,1,640,650,xscale,yscale,0,-1,1);
global.shootspeed = 3;
}
if global.gun == 2 
{
//sprite_index = spr_gun2;
draw_sprite_ext( spr_gun2,1,640,650,xscale,yscale,0,-1,1);
global.shootspeed = 20;
}
if global.gun == 3 
{
//sprite_index = spr_gun3;
draw_sprite_ext( spr_gun3,1,640,650,xscale,yscale,0,-1,1);
}
if global.gun == 4 
{
//sprite_index = spr_gun4;
draw_sprite_ext( spr_gun4,1,640,650,xscale,yscale,0,-1,1);
}


