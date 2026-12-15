if !pause
{
pause = true;
draw = true;
}
else
{
pause = false;
sprite_delete(spr);
instance_activate_all();
}

