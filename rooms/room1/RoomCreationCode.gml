/// @description /instance_create(0, 0, objWaterOverlay);
/// @param 0
/// @param  0
/// @param  objWaterOverlay
//application_surface_enable(false);

if os_type == os_android
{
var base_w = 1280;
var base_h = 720;
var max_w = display_get_width();
var max_h = display_get_height();
var aspect = display_get_width() / display_get_height();

    // portait
    var view_width1 = min(base_w, max_w);
    var view_height1 = view_width1 / aspect;
   


__view_set( e__VW.WView, 0, floor(view_width1 ));
__view_set( e__VW.HView, 0, floor(view_height1 ));
__view_set( e__VW.WPort, 0, max_w );
__view_set( e__VW.HPort, 0, max_h );

surface_resize(application_surface, __view_get( e__VW.WView, 0 ), __view_get( e__VW.HView, 0 ));
}
else if os_type == os_windows
{
display_set_gui_size(1280, 720)
__view_set( e__VW.WView, 0, 1280 );
__view_set( e__VW.HView, 0, 720 );
__view_set( e__VW.WPort, 0, 1280 );
__view_set( e__VW.HPort, 0, 720 );
window_set_size(1280,720);
}