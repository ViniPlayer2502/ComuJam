event_inherited();
estado = "";

#region/// MOVIMENTO
walk_spd = 2;
run_spd = global.spd_run;

hspd = 0;
vspd = 0;

grav = 0.5;
max_fall = 10;

jump_spd = 7;
escala = 3; // Controla o tamanho sem conflitar com dir (-1 ou 1)
#endregion

#region/// DOUBLE JUMP
air_jump_max = 1;
air_jump = air_jump_max;
#endregion

#region/// DIREÇÃO
dir = 1;
#endregion

#region/// ATAQUE
attack_impulse = 4;
attack_time = 10;
attack_timer = 0;
attack_cooldown = 0;
cooldown_max = global.cooldown;
dano_player = 1;
#endregion

#region/// ESTADOS
enum PlayerState {
    IDLE,
    MOVE,
    FALL,
    ATTACK,
    CROUCH
}

state = PlayerState.IDLE;
#endregion

#region/// DASH
dash_timer = 0;
dash_duracao = 10;
dash_spd = 12;
dash_cooldown = 0;
dash_cooldown_max = 45;
dash_dir = 1;
#endregion

#region/// AGACHAR
agachado = false;
crouch_spd = walk_spd * 0.5;
#endregion

#region/// VIDA
vida_maxima = 5;
dano_recebido = 1;
invencivel = 0;
#endregion

#region/// APLICAR MALDIÇÕES DOS PECADOS DERROTADOS
if (global.maldicao_avareza) {
    walk_spd *= 0.65; // Fica pesado pelo ouro
    run_spd *= 0.65;
}
if (global.maldicao_ira) {
    dano_player = 2;   // Bate o dobro
    vida_maxima = 2;   // Fica frágil (morre em 2 hits)
}
if (global.maldicao_gula) {
    escala = 1.4;      // Fica gigante (hitbox maior)
    air_jump_max = 0;  // Perde o pulo duplo
    air_jump = 0;
}
if (global.maldicao_preguica) {
    cooldown_max *= 2; // Ataca bem mais devagar
}

vida_atual = vida_maxima;
#endregion

mostra_estado = false;

<<<<<<< HEAD
=======
if (room == r__sala3 || room == r__sala5) {
    jump_spd *= 1.25; // pulo 25% mais alto nas salas 3 e 5
}
>>>>>>> b2e06b60eb060ca0539c3e2911c2fbd8b128c254
