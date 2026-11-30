event_inherited();

nome_boss = "IRA";
hp_max = 32;   // 3º/4º boss: ~32 golpes com dano 1, ~16 com dano 2
hp = hp_max;

// Velocidade relativa ao player (se ele estiver lento, o boss também fica)
var spd_player = 2;
if (instance_exists(obj_player)) spd_player = obj_player.walk_spd;

move_spd_base  = spd_player * 0.6;
move_spd_furia = spd_player * 0.85;   // nunca mais rápido que o player

tempo_ataque_base  = 150;   
tempo_ataque_furia = 90;    

dash_forca_base  = 11;      // investida mais fácil de ler no começo
dash_forca_furia = 14;

tempo_ataque = tempo_ataque_base;
move_spd = move_spd_base;
dash_forca = dash_forca_base;

em_furia = false;

spr_atk = inimigo_ira_1;
meu_poder = scr_atk_ira;
lista_ataques = [scr_atk_ira];