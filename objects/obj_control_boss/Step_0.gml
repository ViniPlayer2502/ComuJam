// Se o chefe já morreu, espera o timer e muda de sala
if (morto) {
    timer_saida--;
    if (timer_saida <= 0) {
        if (object_index == Obj_Demonio) {
            room_goto(rm_vitoria);
        } else {
            room_goto(rm_hub);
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
    timer = tempo_ataque;
}

// Morreu: remove poder da lista do Demônio e ativa a maldição
if (hp <= 0) {
    var _pos = array_get_index(global.pecados_restantes, meu_poder);
    if (_pos != -1) array_delete(global.pecados_restantes, _pos, 1);

    if (object_index == Obj_inimigo)   global.maldicao_avareza = true;
    if (object_index == Obj_inimigo_1) global.maldicao_ira = true;
    if (object_index == Obj_inimigo_2) global.maldicao_gula = true;
    if (object_index == Obj_inimigo_3) global.maldicao_preguica = true;

    morto = true;
    visible = false; // Fica invisível durante a pausa de saída
}