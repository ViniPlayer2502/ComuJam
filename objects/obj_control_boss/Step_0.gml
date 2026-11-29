// No topo do Step (troca de sala após morrer)
if (morto) {
    timer_saida--;
    if (timer_saida <= 0) {
        if (eh_demonio) {
            room_goto_next();
        } else {
            room_goto_next();
        }
    }
    exit;
}

if (invencivel_boss > 0) invencivel_boss--;

// Toma dano do golpe do player
var _hit = instance_place(x, y, obj_attack_box);
if (_hit != noone && invencivel_boss <= 0) {
    hp -= _hit.dano;
    invencivel_boss = 15;
}

// Executa o ataque sorteado
timer--;
if (timer <= 0 && array_length(lista_ataques) > 0) {
    var _atk = lista_ataques[irandom(array_length(lista_ataques) - 1)];
    _atk();
    
    // Troca para o sprite de ataque do frame 0
    atacando = true;
    sprite_index = spr_atk;
    image_index = 0;
    timer_anim_atk = 25; // Garante que dê tempo de ver mesmo se tiver só 1 frame
    
    timer = tempo_ataque;
}

// Volta para o sprite parado assim que a animação terminar
if (atacando) {
    timer_anim_atk--;
    if (timer_anim_atk <= 0 && image_index >= image_number - 1) {
        atacando = false;
        sprite_index = spr_idle;
        image_index = 0;
    }
}

if (hp <= 0) {
    var _pos = array_get_index(global.pecados_restantes, meu_poder);
    if (_pos != -1) array_delete(global.pecados_restantes, _pos, 1);

    if (meu_poder == scr_atk_avareza)  global.maldicao_avareza = true;
    if (meu_poder == scr_atk_ira)      global.maldicao_ira = true;
    if (meu_poder == scr_atk_gula)     global.maldicao_gula = true;
    if (meu_poder == scr_atk_preguica) global.maldicao_preguica = true;

    morto = true;
    visible = false;
}