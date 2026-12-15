mass = 100000; 
image_index =0;
image_speed = 0;
image_angle = random(360);

for (var i =1; i<5; i++)
{
var leaves = instance_create(x,y,obj_bush_laeves);
leaves = image_index = i;
leaves.depth = -100*i;
leaves.offset = 112/5*(5-i);



}




/*
mass = 100000;                       //Mass

image_speed  = 0;
image_index  = round(random(image_number-1));
image_angle  = 20 - random(40);
image_xscale = 0.9 + random(0.1);
image_yscale = image_xscale;


{
    t = random(pi*2); // Temps
    v = 0.027 + random(0.010); // Valeur de mouvement
    d = random(360); // Direction
}

/* */
/*  */
