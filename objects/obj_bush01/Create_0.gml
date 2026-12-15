s_emit = audio_emitter_create();

// start playing the sound
audio_falloff_set_model(audio_falloff_exponent_distance);
audio_play_sound_on(s_emit, snd_swarm, true, 1);
audio_emitter_falloff(s_emit, 25, 200,1);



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

