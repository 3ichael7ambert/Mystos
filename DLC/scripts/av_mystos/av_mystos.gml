/// MYSTOS • a twin-stick expedition through three pockets of the flooded vale.
function ms_reset(){
 ms_zone=0;ms_hp=7;ms_total=0;ms_burst=0;ms_flash=0;ms_cool=0;ms_speed=0;ms_immune=0;
 ms_d=90;ms_v=0;ms_bearing=0;ms_flare=0;ms_ticks=0;ms_won=0;ms_best=0;ms_chain=0;
 for(var _i=1;_i<=parameter_count();_i++){
  var _arg=parameter_string(_i);
  if(string_pos("--glade=",_arg)==1&&(run_movie>0||run_test))ms_zone=clamp(floor(real(string_delete(_arg,1,8))),0,2);
 }
 ini_open("avalanca_settings.ini");ms_best=ini_read_real("mystos","best",0);ini_close();
 if(global.dy.live)ms_zone=global.dy.variant;
 ms_grove();
 show_debug_message("MYSTOS_READY shader="+string(shader_is_compiled(sh_mystos))+" frames="+string(sprite_get_number(ms_unicorn)));
}
function ms_grove(){
 ms_px=640;ms_py=410;ms_herd=[];ms_seeds=[];ms_fx=[];ms_loot=[];ms_transition=0;ms_shards=0;ms_clock=0;
 ms_incoming=ms_zone==0?7:(ms_zone==1?10:12);ms_goal=ms_incoming;ms_beat=0;ms_pick=0;ms_queen=false;ms_wounds=0;
 var _titles=["LILAC FEN","MOON ORCHARD","THE SUNKEN CROWN"];
 ms_title=_titles[ms_zone];
 ms_rocks=[[365,250],[897,485],[370,513],[923,220]];
 if(ms_zone==1)ms_rocks=[[417,340],[850,360],[640,189],[640,554]];
 if(ms_zone==2)ms_rocks=[[304,398],[967,322]];
 ms_hp=min(7,ms_hp+2);ms_immune=48;ms_cool=0;ms_speed=0;ms_flash=0;
}
function ms_spark(_x,_y,_c,_count){
 repeat(_count)if(array_length(ms_fx)<180)array_push(ms_fx,[_x,_y,random_range(-4,4),random_range(-4,4),irandom_range(14,32),_c]);
}
function ms_spawn(_type){
 var _a=ms_beat*139+ms_zone*42+34;
 var _x=640+lengthdir_x(528,_a),_y=368+lengthdir_y(240,_a);
 if(_type==2){_x=640;_y=172;}
 var _life=_type==2?42:(_type==1?5:3);
 array_push(ms_herd,{xx:_x,yy:_y,face:point_direction(_x,_y,ms_px,ms_py),life:_life,cap:_life,kind:_type,charge:0,wait:105+ms_beat mod 4*22,glow:0,seed:ms_beat*23});
 ms_beat++;ms_spark(_x,_y,$FFABF8,22);
}
function ms_complete(_win){
 if(run_result!="")return;
 run_result=_win?"VALE RESTORED":"LOST IN THE MIST";
 if(_win){run_score+=ms_hp*200;if(ms_won==3)av_earn(4);}
 if(run_score>=10000)av_earn(7);ms_best=max(ms_best,run_score);
 if(!run_test&&run_movie==0){
  ini_open("avalanca_settings.ini");ini_write_real("mystos","best",ms_best);
  if(_win&&ms_won==3)ini_write_real("mystos","cleared",1);ini_close();
 }
 audio_play_sound(_win?av_ui_confirm:av_impact,1,false);
 show_debug_message("MYSTOS_END "+run_result+" seals="+string(ms_won)+" unicorns="+string(ms_total)+" score="+string(run_score)+" life="+string(ms_hp)+" ticks="+string(run_age));
 if(run_test)game_end();
}
function ms_hit(){
 if(ms_immune>0||ms_speed>0)return;
 ms_hp--;ms_wounds++;ms_chain=0;ms_immune=71;ms_spark(ms_px,ms_py,$5972FF,21);
 audio_play_sound(av_impact,0,false);
 if(ms_hp<=0)ms_complete(false);
}
function ms_update(){
 ms_clock++;ms_ticks++;if(run_score>=10000)av_earn(7);ms_immune=max(0,ms_immune-1);ms_cool=max(0,ms_cool-1);ms_flash=max(0,ms_flash-1);
 ms_speed=max(0,ms_speed-1);ms_burst=max(0,ms_burst-1);ms_flare=max(0,ms_flare-1);
 if(ms_transition>0){
  ms_transition--;
  if(ms_transition==0){
   if(ms_zone==2)ms_complete(true);
   else{ms_zone++;ms_grove();}
  }
  return;
 }
 if(ms_incoming>0&&(ms_clock==1||ms_clock==29||ms_clock==56||ms_clock mod (85-ms_zone*14)==0)){
  ms_spawn(ms_zone>0&&ms_incoming mod 3==0?1:0);ms_incoming--;
 }
 if(ms_zone==2&&!ms_queen&&ms_incoming<=6){ms_queen=true;ms_spawn(2);}
 var _axis=ac_keys(),_dx=_axis[0],_dy=_axis[1],_pad=gamepad_is_connected(0),_demo=run_test||run_movie>0;
 var _dash=keyboard_check_pressed(vk_shift)||mouse_check_button_pressed(mb_right)||(_pad&&gamepad_button_check_pressed(0,gp_face2));
 var _cast=_axis[2]||keyboard_check(ord("J")), _manual=mouse_check_button(mb_left);
 var _mx=device_mouse_x_to_gui(0),_my=device_mouse_y_to_gui(0);
 if(_pad){
  var _ax=gamepad_axis_value(0,gp_axisrh),_ay=gamepad_axis_value(0,gp_axisrv);
  if(sqr(_ax)+sqr(_ay)>.12){_manual=true;_mx=ms_px+_ax*90;_my=ms_py+_ay*90;_cast=true;}
 }
 var _best=9999,_tx=ms_px,_ty=ms_py;
 for(var _i=0;_i<array_length(ms_herd);_i++){
  var _u=ms_herd[_i],_r=point_distance(ms_px,ms_py,_u.xx,_u.yy);
  if(_r<_best){_best=_r;_tx=_u.xx;_ty=_u.yy;}
 }
 if(_demo){
  _manual=false;_cast=array_length(ms_herd)>0;
  var _gx=640+270*dcos(ms_clock*1.43),_gy=372+135*dsin(ms_clock*1.43);
  if(array_length(ms_loot)>0&&_best>115){_gx=ms_loot[0][0];_gy=ms_loot[0][1];}
  if(ms_incoming==0&&array_length(ms_herd)==0&&array_length(ms_loot)==0){_gx=640;_gy=368;}
  _dx=clamp((_gx-ms_px)/25,-1,1);_dy=clamp((_gy-ms_py)/25,-1,1);_dash=_best<91;
 }
 var _len=max(1,sqrt(sqr(_dx)+sqr(_dy)));
 if(abs(_dx)+abs(_dy)>.15)ms_bearing=point_direction(0,0,_dx,_dy);
 if(_dash&&ms_cool==0){ms_speed=11;ms_cool=98;ms_immune=max(20,ms_immune);audio_play_sound(av_jump,1,false);}
 if(ms_speed>0){
  ms_px+=lengthdir_x(13,ms_bearing);ms_py+=lengthdir_y(13,ms_bearing);ms_spark(ms_px,ms_py,$FFE987,4);
 }else{ms_px+=4.95*_dx/_len;ms_py+=4.95*_dy/_len;}
 for(var _i=0;_i<array_length(ms_rocks);_i++){
  var _p=ms_rocks[_i],_r=point_distance(ms_px,ms_py,_p[0],_p[1]);
  if(_r<52){var _a=point_direction(_p[0],_p[1],ms_px,ms_py);ms_px=_p[0]+lengthdir_x(52,_a);ms_py=_p[1]+lengthdir_y(52,_a);}
 }
 ms_px=clamp(ms_px,91,1189);ms_py=clamp(ms_py,129,601);
 if(_manual)ms_d=point_direction(ms_px,ms_py,_mx,_my);
 else if(_best<9999)ms_d=point_direction(ms_px,ms_py,_tx,_ty);
 else ms_d=ms_bearing;
 if(_cast&&ms_flash==0&&(_manual||_best<9999)){
  ms_flash=9;ms_flare=5;
  array_push(ms_seeds,[ms_px,ms_py,lengthdir_x(15,ms_d),lengthdir_y(15,ms_d),84,true]);
  audio_play_sound(av_ui_tick,0,false);
 }
 for(var _i=0;_i<array_length(ms_herd);_i++){
  var _u=ms_herd[_i],_boss=_u.kind==2;
  var _target=point_direction(_u.xx,_u.yy,ms_px,ms_py);
  var _move=(_boss?.99:(_u.kind==1?2.2:1.6))+.22*ms_zone+(global.dy.live?.34*global.dy.tier:0);
  _u.glow=max(0,_u.glow-1);_u.wait--;
  if(_u.wait>28){
   _u.face+=clamp(angle_difference(_target+11*dsin(ms_clock*3+_u.seed),_u.face),-6,6);
   if(_boss&&point_distance(ms_px,ms_py,_u.xx,_u.yy)<239)_move=0;
  }else if(_u.wait>0){_move=0;}
  else{
   _move=_boss?9:8;
   if(_u.wait==0){
    ms_spark(_u.xx,_u.yy,$A5F6FF,15);
    if(_boss||_u.kind==1){
     var _n=_boss?12:3;
     for(var _j=0;_j<_n;_j++){
      var _a=_boss?_j*30+ms_clock:_target+(_j-1)*14;
      array_push(ms_seeds,[_u.xx,_u.yy,lengthdir_x(4,_a),lengthdir_y(4,_a),150,false]);
     }
    }
   }
   if(_u.wait<=-22)_u.wait=_boss?82:137;
  }
  _u.xx=clamp(_u.xx+lengthdir_x(_move,_u.face),72,1208);_u.yy=clamp(_u.yy+lengthdir_y(_move,_u.face),126,612);
  if(point_distance(ms_px,ms_py,_u.xx,_u.yy)<(_boss?63:40)){ms_hit();if(run_result!="")return;}
 }
 for(var _i=array_length(ms_seeds)-1;_i>=0;_i--){
  var _s=ms_seeds[_i];_s[0]+=_s[2];_s[1]+=_s[3];_s[4]--;
  if(_s[5]){
   for(var _j=array_length(ms_herd)-1;_j>=0;_j--){
    var _u=ms_herd[_j];
    if(point_distance(_s[0],_s[1],_u.xx,_u.yy)<(_u.kind==2?63:37)){
     _u.glow=6;_u.life--;_s[4]=0;ms_spark(_s[0],_s[1],$B8F2FF,5);
     if(_u.life<=0){
      ms_total++;ms_chain++;if(_u.kind==2)av_earn(3);if(ms_chain>=8)av_earn(6);run_score+=125+min(ms_chain,8)*25;
      ms_spark(_u.xx,_u.yy,$FDA2FA,34);array_push(ms_loot,[_u.xx,_u.yy,0]);
      array_delete(ms_herd,_j,1);audio_play_sound(av_land,0,false);
     }
     break;
    }
   }
  }else if(point_distance(ms_px,ms_py,_s[0],_s[1])<31){ms_hit();_s[4]=0;if(run_result!="")return;}
  if(_s[4]<=0)array_delete(ms_seeds,_i,1);else ms_seeds[_i]=_s;
 }
 for(var _i=array_length(ms_loot)-1;_i>=0;_i--){
  var _p=ms_loot[_i];_p[2]++;
  if(point_distance(ms_px,ms_py,_p[0],_p[1])<135||_p[2]>185){_p[0]=lerp(_p[0],ms_px,.115);_p[1]=lerp(_p[1],ms_py,.115);}
  if(point_distance(ms_px,ms_py,_p[0],_p[1])<36){
   ms_shards++;ms_pick++;av_earn(0);run_score+=60;ms_cool=max(0,ms_cool-24);
   if(ms_pick mod 4==0)ms_hp=min(7,ms_hp+1);
   array_delete(ms_loot,_i,1);audio_play_sound(av_ui_confirm,0,false);
  }else ms_loot[_i]=_p;
 }
 for(var _i=array_length(ms_fx)-1;_i>=0;_i--){
  var _p=ms_fx[_i];_p[0]+=_p[2];_p[1]+=_p[3];_p[4]--;
  if(_p[4]<=0)array_delete(ms_fx,_i,1);else ms_fx[_i]=_p;
 }
 if(ms_incoming==0&&array_length(ms_herd)==0&&array_length(ms_loot)==0&&point_distance(ms_px,ms_py,640,368)<84){
  if(ms_zone<2)av_earn(1+ms_zone);
  if(ms_wounds==0)av_earn(5);
  ms_won++;ms_transition=54;ms_seeds=[];audio_play_sound(av_ui_confirm,0,false);
  show_debug_message("SEAL "+string(ms_zone)+" crystals="+string(ms_shards)+" tick="+string(run_age));
 }
 if(run_test&&run_age>5500)ms_complete(false);
}


function ms_horse(_u){
 var _boss=_u.kind==2,_t=ms_clock*15+_u.seed,_s=_boss?1.48:(_u.kind==1?.92:.8);
 if(variable_struct_exists(_u,"hero"))_s=2.47;
 var _rim=_boss?$63D6FF:(_u.kind==1?$FFCE72:$F497FA);
 var _m=matrix_get(matrix_world);
 matrix_set(matrix_world,matrix_build(_u.xx,_u.yy,0,0,0,_u.face,_s,_s,1));
 draw_set_color($201324);draw_set_alpha(.5);draw_ellipse(-65,-23,69,27,false);draw_set_alpha(1);
 if(_u.wait>0&&_u.wait<=28){
  draw_set_alpha(.53);draw_set_color($759CFF);draw_triangle(42,-4,42,4,274,0,false);draw_set_alpha(1);
 }
 var _palette=[ $CF73FC,$5682FF,$6FF2FF,$99FB6A,$FFDF71,$FF88AB];
 for(var _i=0;_i<6;_i++){
  draw_set_color(_palette[_i]);
  var _old=(_i-2.5)*3;
  for(var _j=1;_j<=8;_j++){
   var _dy=(_i-2.5)*(2+_j*.38)+_j*1.2*dsin(_t*.54+_i*7-_j*29);
   draw_line_width(-28-(_j-1)*10,_old,-28-_j*10,_dy,5-_j*.29);
   _old=_dy;
  }
 }
 for(var _i=-1;_i<=1;_i+=2){
  var _hoof=11*_i*dsin(_t);
  for(var _k=-1;_k<=1;_k+=2){
   var _ox=_k*24,_hx=_k*46+_hoof;
   draw_set_color($4B3559);draw_line_width(_ox,_i*12,_hx,_i*23,10);
   draw_set_color($E9E5FD);draw_line_width(_ox,_i*12,_hx,_i*23,6);
   draw_set_color(_rim);draw_circle(_hx,_i*23,5,false);
  }
  if(_boss)for(var _j=0;_j<6;_j++){
   var _y=(50+_j*5+12*dsin(_t*.4))*_i;
   draw_set_color(_j mod 2==0?_rim:$E0FAFF);draw_triangle(22-_j*6,_i*11,-19-_j*7,_i*14,-73+_j*20,_y,false);
  }
 }
 draw_sprite_ext(ms_unicorn,floor(ms_clock*.27+_u.seed) mod 14,-7,0,1,1.32,0,c_white,1);
 // A silver neck with a fanned mane, almond ears and a tapered spiral horn.
 for(var _i=0;_i<6;_i++){
  draw_set_color(_palette[_i]);
  var _h=(_i-2.5)*4;draw_triangle(56,_h-5,56,_h+4,4+_i*2,_h*1.75+6*dsin(_t*.7+_i*18),false);
 }
 for(var _i=-1;_i<=1;_i+=2){
  draw_set_color($51395F);draw_triangle(38,_i*26,57,_i*12,44,_i*7,false);
  draw_set_color($D0B1F7);draw_triangle(41,_i*22,53,_i*12,45,_i*9,false);
 }
 draw_set_color($56314D);draw_ellipse(40,-16,74,16,false);draw_set_color($F1EFFC);draw_ellipse(42,-14,75,14,false);
 draw_set_color($D8BFE2);draw_ellipse(66,-10,85,10,false);
 for(var _i=-1;_i<=1;_i+=2){
  draw_set_color($381F38);draw_ellipse(56,10*_i-3,64,10*_i+3,false);draw_circle(80,5*_i,2,false);
  draw_set_color(c_white);draw_circle(61,10*_i,1.5,false);
 }
 draw_set_color($5A3282);draw_triangle(53,-8,53,8,112,0,false);
 draw_set_color($44BEFF);draw_triangle(55,-6,55,6,110,0,false);draw_set_color($CCFFFF);draw_triangle(55,-5,55,0,110,0,false);
 for(var _i=0;_i<4;_i++){
  var _xx=58+_i*10;draw_set_color($5583CF);draw_line_width(_xx,-5+_i,_xx+6,5-_i,2);
 }
 if(_u.glow>0){draw_set_color(c_white);draw_set_alpha(_u.glow*.08);draw_ellipse(-43,-26,53,26,false);draw_set_alpha(1);}
 matrix_set(matrix_world,_m);
 if(_boss){draw_set_color($210C25);draw_roundrect(412,106,868,132,false);draw_set_color(_rim);draw_rectangle(418,113,418+444*_u.life/_u.cap,125,false);}
}
function ms_draw(){
 draw_set_alpha(1);draw_set_color($392537);
 if(shader_is_compiled(sh_mystos)){
  draw_set_color(c_white);shader_set(sh_mystos);shader_set_uniform_f(shader_get_uniform(sh_mystos,"u_vale"),ms_ticks/60,ms_zone,ms_px,ms_py);
 }
 draw_rectangle(0,0,1280,720,false);shader_reset();
 var _plants=[ms_leaf,ms_bush,ms_flower,ms_bloom,ms_cap];
 for(var _j=0;_j<74;_j++){
  var _a=_j*137.5,_x=640+lengthdir_x(639+19*dsin(_j*137),_a),_y=365+lengthdir_y(315+26*dsin(_j*91),_a);
  var _sp=_plants[_j mod 5];
  var _s=(81+(_j*91 mod 54))/sprite_get_width(_sp);
  draw_sprite_ext(_sp,0,_x,_y,_s,_s,_a+4*dsin(ms_clock*1.8+_j),$DDBACD,.9);
 }
 var _open=ms_incoming==0&&array_length(ms_herd)==0&&array_length(ms_loot)==0;
 draw_set_color($28132D);draw_set_alpha(.44);draw_circle(640,368,99,false);draw_set_alpha(1);
 var _col=_open?$6EFFBE:$D688B9;
 draw_set_color(_col);draw_circle(640,368,82,true);draw_circle(640,368,92,true);
 for(var _j=0;_j<12;_j++){
  var _a=ms_ticks*.38+30*_j;
  var _x=640+lengthdir_x(87,_a),_y=368+lengthdir_y(87,_a);
  ac_glow(_x,_y,_open?7:3,_col);draw_line(_x,_y,640+lengthdir_x(87,_a+120),368+lengthdir_y(87,_a+120));
 }
 for(var _i=0;_i<array_length(ms_rocks);_i++){
  var _p=ms_rocks[_i];
  draw_set_color($1F1224);draw_set_alpha(.5);draw_ellipse(_p[0]-53,_p[1]-32,_p[0]+53,_p[1]+49,false);draw_set_alpha(1);
  draw_sprite_ext(ms_rock,0,_p[0],_p[1],.2,.2,_i*153,$F6CCD7,1);
  draw_sprite_ext(ms_cap,0,_p[0]-29,_p[1]+18,.45,.45,30,c_white,1);
  draw_sprite_ext(ms_flower,0,_p[0]+23,_p[1]-13,.155,.155,ms_ticks*.08,c_white,1);
 }
 for(var _i=0;_i<array_length(ms_herd);_i++)ms_horse(ms_herd[_i]);
 for(var _i=0;_i<array_length(ms_loot);_i++){
  var _p=ms_loot[_i];ac_glow(_p[0],_p[1],13,$E3FA58);
  draw_set_color(c_white);draw_triangle(_p[0]-6,_p[1],_p[0]+6,_p[1],_p[0],_p[1]-15,false);
 }
 draw_set_color($27172F);draw_set_alpha(.65);draw_ellipse(ms_px-31,ms_py-23,ms_px+31,ms_py+34,false);draw_set_alpha(1);
 draw_set_color($EBFF7A);draw_circle(ms_px,ms_py,31+3*dsin(ms_clock*4),true);
 if(ms_immune mod 6<4)ac_portrait(global.ac_rider,ms_px,ms_py,.99,ms_d+90,ms_ticks*.12);
 var _tipx=ms_px+lengthdir_x(51,ms_d),_tipy=ms_py+lengthdir_y(51,ms_d);
 ac_glow(_tipx,_tipy,ms_flare+5,$F6FF85);
 gpu_set_blendmode(bm_add);
 for(var _i=0;_i<array_length(ms_seeds);_i++){
  var _p=ms_seeds[_i];ac_glow(_p[0],_p[1],7,_p[5]?$EBFF47:$3568FF);draw_line_width(_p[0],_p[1],_p[0]-_p[2],_p[1]-_p[3],6);
 }
 for(var _i=0;_i<array_length(ms_fx);_i++){var _p=ms_fx[_i];draw_set_color(_p[5]);draw_circle(_p[0],_p[1],_p[4]*.18,false);}
 for(var _i=0;_i<41;_i++){
  draw_set_color($C9FCFF);draw_circle((_i*457+12*dsin(ms_ticks+_i)) mod 1280,720-((_i*169+ms_ticks*.47) mod 720),1+dsin(ms_clock*4+_i*19),false);
 }
 gpu_set_blendmode(bm_normal);
 draw_set_color($271225);draw_set_alpha(.96);draw_roundrect(50,22,1230,94,false);draw_roundrect(110,644,1170,699,false);draw_set_alpha(1);
 ac_label(201,39,"M Y T H O S",1.99,$FFE0FB);ac_label(630,37,"0"+string(ms_zone+1)+"   /   "+ms_title,1.52,$A1FDFF);
 ac_label(630,68,string(run_score)+" pts     Crystals   "+string(ms_shards)+" / "+string(ms_goal+(ms_zone==2)),1.1);
 for(var _j=0;_j<7;_j++){draw_set_color(_j<ms_hp?$9F79FF:$604450);draw_roundrect(943+_j*36,41,974+_j*36,61,false);}
 draw_set_color($DEFF78);draw_rectangle(943,72,943+247*(1-ms_cool/98),77,false);
 ac_label(640,660,_open?"Return to the glowing seal in the centre":"WASD   Move      Space   Auto-aim      Mouse   Aim / cast      Shift   Dash      Esc   Pause",1.19);
 if(ms_transition>0){draw_set_color($241021);draw_roundrect(430,319,850,405,false);ac_label(640,341,"SEAL RESTORED",2,$8FFFA8);}
 if(run_result!=""){
  draw_set_color($241021);draw_roundrect(324,224,956,483,false);ac_label(640,258,run_result,2.3,$A1FDFF);
  ac_label(640,328,string(ms_won)+" seals    /    "+string(run_score)+" pts    /    Best "+string(ms_best));
  ac_label(640,413,"Enter    Retry       Esc    Menu",1.24);
 }
 draw_set_halign(fa_left);draw_set_color(c_white);draw_set_alpha(1);
}


/// Local achievements. Each index maps to a stable disk key, independent of display order.
function av_crests_load(){
 global.av_emblems=[
  ["first","First light","Collect your first crystal in Mythos."],
  ["fen","Lilac keeper","Restore the seal in Lilac Fen."],
  ["orchard","Moon gardener","Restore the Moon Orchard seal."],
  ["crown","Crown breaker","Defeat the winged unicorn guardian."],
  ["vale","Keeper of the vale","Restore all three seals in one trip."],
  ["unbroken","Untouched","Restore a seal without taking a hit."],
  ["rush","Prism chain","Defeat eight unicorns between hits."],
  ["master","Star collector","Score 10,000 points in Mythos."],
  ["style","Clean rotation","Land a full 360 on a ride."],
  ["line","On the line","Thread five gates in a row."],
  ["court","Home advantage","Win soccer, flag capture or sumo."],
  ["orbit","Orbital pilot","Clear three laps in either orbit event."]
 ];
 global.av_badges=array_create(array_length(global.av_emblems),false);
 global.av_badge_total=0;global.av_award_queue=[];global.av_award_clock=0;global.av_award_id=-1;
 global.av_badge_test=false;global.av_badge_replay=false;global.av_badge_proof=false;global.av_badge_auto=false;
 for(var _i=1;_i<=parameter_count();_i++){
  var _p=parameter_string(_i);
  if(_p=="--award-test")global.av_badge_test=true;
  if(_p=="--award-check")global.av_badge_proof=true;
  if(_p=="--award-film")global.av_badge_replay=true;
  if(string_pos("--film=",_p)==1||_p=="--ride-test"||_p=="--qa")global.av_badge_auto=true;
 }
 ini_open("avalanca_settings.ini");
 var _prior=ini_read_real("mystos","cleared",0)>0,_top=ini_read_real("mystos","best",0);
 for(var _i=0;_i<array_length(global.av_emblems);_i++){
  var _got=ini_read_real("achievements",global.av_emblems[_i][0],0)>0;
  if((_prior&&_i<=4)||(_i==7&&_top>=10000))_got=true;
  global.av_badges[_i]=_got;
  if(_got)global.av_badge_total++;
 }
 ini_close();
 show_debug_message("AWARDS_LOADED "+string(global.av_badge_total)+" flags="+json_stringify(global.av_badges));
}
function av_earn(_id){
 if((global.dy.test&&!global.av_badge_test&&!global.av_badge_auto)||global.av_badges[_id])return;
 global.av_badges[_id]=true;global.av_badge_total++;
 if(!global.av_badge_auto||global.av_badge_test){
  ini_open("avalanca_settings.ini");ini_write_real("achievements",global.av_emblems[_id][0],1);ini_close();
 }
 array_push(global.av_award_queue,_id);
 show_debug_message("AWARD_EARNED "+global.av_emblems[_id][0]);
}
function av_badge_icon(_x,_y,_scale,_id,_lit){
 var _gold=_lit?(_id<8?$90E8FF:$EEFF8A):$795D55;
 draw_set_color($24142B);draw_circle(_x,_y,25*_scale,false);
 draw_set_color(_gold);draw_circle(_x,_y,24*_scale,true);draw_circle(_x,_y,21*_scale,true);
 var _n=4+(_id mod 4);
 for(var _k=0;_k<_n;_k++){
  var _a=90+_k*360/_n;
  draw_triangle(_x+lengthdir_x(18*_scale,_a),_y+lengthdir_y(18*_scale,_a),
    _x+lengthdir_x(6*_scale,_a+64),_y+lengthdir_y(6*_scale,_a+64),
    _x+lengthdir_x(6*_scale,_a-64),_y+lengthdir_y(6*_scale,_a-64),false);
 }
 draw_set_color(_lit?c_white:$382933);draw_circle(_x,_y,3*_scale,false);
}
function av_award_pop(){
 if(global.av_award_clock<=0){
  if(array_length(global.av_award_queue)==0)return;
  global.av_award_id=global.av_award_queue[0];array_delete(global.av_award_queue,0,1);
  global.av_award_clock=134;
  if(!run_test)audio_play_sound(av_ui_confirm,1,false);
 }
 var _id=global.av_award_id,_left=global.av_award_clock;
 var _x=902+385*sqr(max(0,1-min(_left,134-_left)/16));
 draw_set_alpha(.96);draw_set_color($281324);draw_roundrect(_x,133,_x+348,212,false);
 draw_set_alpha(1);av_badge_icon(_x+46,172,1.12,_id,true);
 draw_set_halign(fa_left);draw_set_color($93E5FF);draw_text(_x+88,144,"ACHIEVEMENT UNLOCKED");
 draw_set_color(c_white);draw_text_transformed(_x+88,168,global.av_emblems[_id][1],1.34,1.34,0);
 global.av_award_clock--;
}
function av_journal(){
 draw_set_alpha(.92);draw_set_color($201122);draw_rectangle(0,0,1280,720,false);draw_set_alpha(1);
 draw_set_halign(fa_left);draw_set_color($93E5FF);draw_text_transformed(86,52,"MYSTOS    /    AVALANCA",1.28,1.28,0);
 draw_set_color(c_white);draw_text_transformed(86,86,"Achievements",2.55,2.55,0);
 draw_text_transformed(1027,91,string(global.av_badge_total)+"  /  12",1.68,1.68,0);
 draw_set_color($654459);draw_rectangle(87,151,1193,156,false);draw_set_color($93E5FF);draw_rectangle(87,151,87+1106*global.av_badge_total/12,156,false);
 for(var _i=0;_i<12;_i++){
  var _x=86+(_i mod 2)*566,_y=179+floor(_i/2)*71,_got=global.av_badges[_i];
  draw_set_color(_got?$4C3043:$302034);draw_roundrect(_x,_y,_x+541,_y+63,false);
  av_badge_icon(_x+40,_y+31,.93,_i,_got);
  draw_set_color(_got?(_i<8?$93E5FF:$EEFFA4):$B4A4B6);
  draw_text_transformed(_x+84,_y+7,global.av_emblems[_i][1],1.24,1.24,0);
  draw_set_color(c_white);draw_text(_x+84,_y+36,global.av_emblems[_i][2]);
  if(_got){draw_set_color($8AFBF0);draw_line_width(_x+500,_y+21,_x+506,_y+27,3);draw_line_width(_x+506,_y+27,_x+519,_y+13,3);}
 }
 draw_set_color($93E5FF);draw_text_transformed(87,638,"Gold    Mythos       Mint    Avalanca",1.16,1.16,0);
 draw_set_color(c_white);draw_text_transformed(866,638,"T  /  Esc  /  B     Close",1.2,1.2,0);
}


