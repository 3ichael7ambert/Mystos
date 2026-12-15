//draw_set_font(font0);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

pause = false;      //Pause controller
intensity = 0.5;    //Blur intensity... Lower is more!
steps = 3;          //Amount of blur surfaces... more is better but slower...
draw = false;       //Draw to surface controller
spr = -1;           //This will hold the final blurred sprite

