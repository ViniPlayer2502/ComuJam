hp_max = 20;
hp = hp_max;
nome_boss = "CHEFE";

tempo_ataque = 120;
timer = tempo_ataque;
invencivel_boss = 0;

meu_poder = noone;
lista_ataques = [];

morto = false;
timer_saida = 90; // 1.5 segundo antes de voltar ao hub ou ir pra vitória
eh_demonio = false;

spr_idle = sprite_index; // Puxa automaticamente o sprite normal que você colocou no objeto
spr_atk = sprite_index;  // Cada chefe filho vai trocar isso pelo sprite de ataque dele
atacando = false;
timer_anim_atk = 0;

move_spd = 1.5; // Velocidade que o boss anda atrás de você
dash_spd = 0;   // Impulso extra para o ataque da Ira
hspd = 0;
vspd = 0;
grav = 0.5;
dir = 1;

escala_x = abs(image_xscale);

tempo_esc = 0;
tempo_esc_max = game_get_speed(gamespeed_fps) * 5; // 5 segundos

texto_maldicao = "";
timer_saida = 240;