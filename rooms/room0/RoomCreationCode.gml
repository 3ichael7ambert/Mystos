application_surface_enable(true); 

/*


if os_type == os_android
{
var base_w = 720;
var base_h = 1280;
var max_w = display_get_width();
var max_h = display_get_height();
var aspect = display_get_width() / display_get_height();

    // portait
    var VIEW_WIDTH = min(base_w, max_w);
    var VIEW_HEIGHT = VIEW_WIDTH / aspect;
   


view_wview[0] = floor(VIEW_WIDTH);
view_hview[0] = floor(VIEW_HEIGHT);
view_wport[0] = max_w;
view_hport[0] = max_h;

surface_resize(application_surface, view_wview[0], view_hview[0]);
}
else if os_type == os_windows
{
display_set_gui_size(640, 480)
view_wview = 640;
view_hview = 480;
view_wport = 640;
view_hport = 480;
window_set_size(640,480);
}