x=-sprite_width*2;
y=-sprite_height*2;
draw_self();

var w,h,_y;
w=room_width * global.lbWidth;
h=room_height * global.lbHeight;
_y= room_height * global.lbYPos;

draw_set_color(global.lbBackCol);
draw_rectangle(0,0,room_width,room_height,false);
draw_healthbar(room_width/2 - w/2,_y-h/2,room_width/2 + w/2,_y+h/2,(done/total)*100,0,global.lbBarCol,global.lbBarCol,0,false,true);

if global.lbTextCol>-1 then draw_set_color(global.lbTextCol);
else draw_set_color(global.lbBarCol);

if global.lbFont>-1 then draw_set_font(global.lbFont);

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text(room_width/2,_y-h/2-(string_height(string_hash_to_newline("|"))*1.1),string_hash_to_newline(global.lbText));

draw_set_halign(fa_left);
draw_set_color(c_red);

animation += 1;

