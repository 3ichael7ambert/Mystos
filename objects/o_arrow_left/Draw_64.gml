draw_sprite_ext( spr_arrow, 1, 405, 650, -1, 1, 0, -1, 1 );
/*

//draw_sprite_ext( spr_arrow, 1, view_xview[0]+370, view_yview[0]+590, -1, 1, 0, -1, 0.5 );
draw_sprite_ext( spr_arrow, 1, 405, 650, -1, 1, 0, -1, 1 );

if point_in_rectangle(window_mouse_get_x(),window_mouse_get_y(),380,620,425,670) //Here we are checking if the mouse's position in the window is the same as the boundaries for our button
{
    ///draw_set_alpha(0.8); //If the mouse is in the the area of our button then we set the opacity to 0.8
    hovering = 2; //Set the hovering to 2 since we are hovering over the second button
};
else //If the mouse is not inside the point
{
   // draw_set_alpha(0.5); //Set the alpha back to normal
};

//draw_rectangle(350,570,390,620,false);
if mouse_check_button_pressed(mb_left)&& hovering > 0 //If the mouse button is pressed & we are hovering over a button
{
audio_play_sound(snd_Explosion_Grenade, 0, false);
}
hovering=0;    

/* */
/*  */
