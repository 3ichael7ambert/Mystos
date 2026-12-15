/// @description surface and aspect ratio
surf = -1;

globalvar aspect_r;
aspect_r=display_get_width()/display_get_height();
__view_set( e__VW.WView, 0, 1280 );
__view_set( e__VW.HView, 0, __view_get( e__VW.WView, 0 )/aspect_r );

__view_set( e__VW.WPort, 0, __view_get( e__VW.WView, 0 ) );
__view_set( e__VW.HPort, 0, __view_get( e__VW.HView, 0 ) );

//surface_resize(application_surface,view_wview[0],view_hview[0]);

window_set_size(__view_get( e__VW.WView, 0 ),__view_get( e__VW.HView, 0 ));
display_set_gui_size(__view_get( e__VW.WView, 0 ),__view_get( e__VW.HView, 0 ));

