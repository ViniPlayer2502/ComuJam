if (morto) {
    timer_saida--;
    if (timer_saida <= 0 || (timer_saida < 180 && (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)))) {
        if (eh_demonio) {
            room_goto(rm_vitoria);
        } else {
            room_goto(rm_hub);
        }
    }
    exit;
}

if (invencivel_boss > 0) invencivel_boss--;

// Vira para o lado do player e anda na direção dele
if (instance_exists(obj_player)) {
    var _dist = obj_player.x - x;
    if (abs(_dist) > 16) {
        dir = sign(_dist);
    }
}
image_xscale = dir * escala_x;

// Soma o passo normal com o impulso do dash
hspd = (dir * move_spd) + dash_spd;
dash_spd = lerp(dash_spd, 0, 0.1); // Freia o dash aos poucos

// Gravidade
if (!place_meeting(x, y + 1, obj_solid)) {
    vspd += grav;
}

// Colisão Horizontal com paredes
if (place_meeting(x + hspd, y, obj_solid)) {
    while (!place_meeting(x + sign(hspd), y, obj_solid)) {
        x += sign(hspd);
    }
    hspd = 0;
    dash_spd = 0;
}
x += hspd;

// Colisão Vertical com o chão
if (place_meeting(x, y + vspd, obj_solid)) {
    while (!place_meeting(x, y + sign(vspd), obj_solid)) {
        y += sign(vspd);
    }
    vspd = 0;
}
y += vspd;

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

    if (meu_poder == scr_atk_avareza) {
        global.maldicao_avareza = true;
        texto_maldicao = "MALDIÇÃO DA AVAREZA ADQUIRIDA!\nO peso do ouro te atrasa: sua velocidade diminuiu.";
    }
    if (meu_poder == scr_atk_ira) {
        global.maldicao_ira = true;
        texto_maldicao = "MALDIÇÃO DA IRA ADQUIRIDA!\nA fúria consome sua defesa: você recebe mais dano.";
    }
    if (meu_poder == scr_atk_gula) {
        global.maldicao_gula = true;
        texto_maldicao = "MALDIÇÃO DA GULA ADQUIRIDA!\nSeu corpo está exausto: sua vida máxima diminuiu.";
    }
    if (meu_poder == scr_atk_preguica) {
        global.maldicao_preguica = true;
        texto_maldicao = "MALDIÇÃO DA PREGUIÇA ADQUIRIDA!\nO cansaço domina seus braços: seus ataques ficaram mais lentos.";
    }
    if (eh_demonio) {
        texto_maldicao = "O DIABO FOI DERROTADO!\nPreparando o julgamento final...";
    }

    instance_destroy(obj_tiro_boss);
    morto = true;
    visible = false;
}

// Toma dano alto quando recebe de volta um projétil rebatido pelo parry
var _tiro_devolvido = instance_place(x, y, obj_tiro_boss);
if (_tiro_devolvido != noone && _tiro_devolvido.refletido) {
    hp -= 3;
    invencivel_boss = 10;
    instance_destroy(_tiro_devolvido);
}

// Segurar ESC por 5 segundos para voltar ao menu
if (keyboard_check(vk_escape)) {
    tempo_esc++;
    if (tempo_esc >= tempo_esc_max) {
        room_goto(rm_menu); // Troque rm_menu pelo nome exato da sua sala de menu
        exit;
    }
} else {
    tempo_esc = 0; // Zera o contador se o jogador soltar o ESC antes dos 5s
}