//x=mean(object16.phy_rotation);
// y=mean(object16.phy_rotation);
//rot = object17.phy_rotation-90;
x = obj_Player.x;
y = obj_Player.y;

//phy_rotation = object17.phy_rotation-90;



//x+=(o_player.x-x)/10;
//x=o_player.x;
//y=o_player.y;
//y+=(o_player.y-y)/10;

//if room=room0{view_angle[0] = o_player.phy_rotation+180;}

var view = 0;
var amount = __view_get( e__VW.WView, view )/10;
var angle = 0;
var amount1 = __view_get( e__VW.Angle, angle )/10;

if obj_Player.speed>=2
{
scr_view_zoom(.002,view);
}
else
{
scr_view_zoom(-.004,view);
}


