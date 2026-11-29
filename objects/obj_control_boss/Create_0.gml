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