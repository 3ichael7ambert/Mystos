/* Drawing the joysticks. If you don't use a custom sprite, it will obey alpha values and the set color. */

draw_set_colour(c_white);
draw_set_alpha(0.6);
if vstick_get_active(0){

    vstick_draw(0);
}
vstick_draw(1);
draw_set_alpha(1);



/* Just printing the axis values, so you can see the square calculation at work. */
//draw_text(5,5,"Left joystick:#x-axis: " + string(vstick_get_xaxis(0))+"#y-axis: "+string(vstick_get_yaxis(0))+"#deviation: "+string(vstick_get_fraction(0))+"##
//Right joystick:#x-axis: "+string(vstick_get_xaxis(1))+"#y-axis: "+string(vstick_get_yaxis(1)));



/* */
/*  */
