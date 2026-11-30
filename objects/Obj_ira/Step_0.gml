event_inherited();

var vida = hp / hp_max;   // 1 = cheio, 0 = morrendo

tempo_ataque = lerp(tempo_ataque_furia, tempo_ataque_base, vida);
move_spd     = lerp(move_spd_furia, move_spd_base, vida);
dash_forca   = lerp(dash_forca_furia, dash_forca_base, vida);

if (!em_furia && vida <= 0.5) {
    em_furia = true;
    image_blend = c_red;
}