/// @description scr view zoom
var amount = 1+argument[0];
var view = argument[1];

if (__view_get( e__VW.WView, view ) <= 840 && amount<1) exit;
if (__view_get( e__VW.WView, view ) >= 1440 && amount>1) exit;


var offx = abs(__view_get( e__VW.WView, view )*amount - __view_get( e__VW.WView, view ));
var offy = abs(__view_get( e__VW.HView, view )*amount - __view_get( e__VW.HView, view ));


__view_set( e__VW.WView, view, __view_get( e__VW.WView, view ) * (amount) );
__view_set( e__VW.HView, view, __view_get( e__VW.HView, view ) * (amount) );

if (amount < 1)
{
__view_set( e__VW.XView, view, __view_get( e__VW.XView, view ) + (offx/2) );
__view_set( e__VW.YView, view, __view_get( e__VW.YView, view ) + (offy/2) );
}
else if (amount>1)
{
__view_set( e__VW.XView, view, __view_get( e__VW.XView, view ) - (offx/2) );
__view_set( e__VW.YView, view, __view_get( e__VW.YView, view ) - (offy/2) );
}
