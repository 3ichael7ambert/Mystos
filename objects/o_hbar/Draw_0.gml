draw_sprite(spr_hbar_bg ,1,__view_get( e__VW.XView, 0 )+46,__view_get( e__VW.YView, 0 )+34);
draw_sprite_ext(spr_hbar_inner ,1,__view_get( e__VW.XView, 0 )+46,__view_get( e__VW.YView, 0 )+34,obj_Player.phealth/100,1,0,c_white,1 );
draw_sprite(spr_hbar_border,1,__view_get( e__VW.XView, 0 )+15,__view_get( e__VW.YView, 0 )+15);

