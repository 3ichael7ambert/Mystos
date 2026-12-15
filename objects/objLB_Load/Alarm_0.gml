done += 1;
//if done >= total then room_goto(global.lbloadRoom);
//else
{
    alarm[0] = 1;
    if image_index == image_number-1
    {
        sprI += 1;
        subI = 0;
        sprite_index = ds_list_find_value(global.lbSpriteList[global.lbloadRoom],sprI);
    }
    else
    {
        subI += 1;
        image_index = subI;
    }
}

