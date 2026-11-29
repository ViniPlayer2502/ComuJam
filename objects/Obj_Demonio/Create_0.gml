event_inherited();
spr_atk = inimigo_demonio_1
nome_boss = "O DIABO";
lista_ataques = [scr_atk_demonio_base];

var _absorvidos = array_length(global.pecados_restantes);
for (var i = 0; i < _absorvidos; i++) {
    array_push(lista_ataques, global.pecados_restantes[i]);
}

hp_max = 30 + (_absorvidos * 15);
hp = hp_max;
tempo_ataque = 90;

eh_demonio = true;

move_spd = 2.5;