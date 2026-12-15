/*LOADING BAR OBJECT
You don't need to do anything to this, unless you're totally pro.
And that's why I didn't comment it..
*/
animation = 0;

total = 0;
for(i=0;i<ds_list_size(global.lbSpriteList[global.lbloadRoom]);i+=1)
{
    sprite_index=ds_list_find_value(global.lbSpriteList[global.lbloadRoom],i);
    total+=image_number;
}
done = 0;
sprI = 0;
subI = 0;
sprite_index = ds_list_find_value(global.lbSpriteList[global.lbloadRoom],sprI);
alarm[0] = 1;
image_speed = 0;



/* */
/*  */
