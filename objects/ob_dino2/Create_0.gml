grid=mp_grid_create(0,0,room_width/64, room_height/64,32,32);
path=path_add();
mp_grid_add_instances(path,obj_Col_Parent,1);
mp_grid_path(grid,path,x,y,global.Player_x,global.Player_y,1);
path_start(path,3,"",1);

