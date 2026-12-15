

surf = -1;

// Setting the view right, just to make the example look prettier. 
globalvar aspect_r;
aspect_r=display_get_width()/display_get_height();
__view_set( e__VW.WView, 0, 1280 );
__view_set( e__VW.HView, 0, __view_get( e__VW.WView, 0 )/aspect_r );

__view_set( e__VW.WPort, 0, __view_get( e__VW.WView, 0 ) );
__view_set( e__VW.HPort, 0, __view_get( e__VW.HView, 0 ) );

//surface_resize(application_surface,view_wview[0],view_hview[0]);

window_set_size(__view_get( e__VW.WView, 0 ),__view_get( e__VW.HView, 0 ));
display_set_gui_size(__view_get( e__VW.WView, 0 ),__view_get( e__VW.HView, 0 ));

// Creating two joysticks, one with square calculation and one without, so you can see the difference.

//radius of joysticks
r=70;

vstick_init(0,60+r,display_get_gui_height()-(60+r),r,true,spr_joystick_back,spr_joystick_top);
vstick_init(1,display_get_gui_width()-(60+r),display_get_gui_height()-(60+r),r,false,spr_joystick_back,spr_joystick_top);

/* It's used like this: vstick_init(stick id,x,y,r,square_calculation,backsprite,frontsprite);
If you need more info, there are some comments in the script, and on the forum aswell. */



/* */
/*  */
