function scr_atk_avareza() {
    if (!instance_exists(obj_player)) return;
    var _dir = point_direction(x, y - 24, obj_player.x, obj_player.y - 16);
    
    for (var i = -2; i <= 2; i++) {
        var _tiro = instance_create_layer(x, y - 24, "Instances", obj_tiro_boss);
        _tiro.sprite_index = spr_proj_avareza; // Coloque o sprite do projétil da Avareza
        _tiro.direction = _dir + (i * 15);
        _tiro.speed = 5;
    }
}

function scr_atk_ira() {
    // Esse já está pronto para plataforma, não precisa mudar nada
    if (!instance_exists(obj_player)) return;
    var _lado = sign(obj_player.x - x);
    if (_lado == 0) _lado = 1;
    dash_spd = _lado * 14;
}

function scr_atk_gula() {
    if (!instance_exists(obj_player)) return;
    var _tiro = instance_create_layer(x, y - 24, "Instances", obj_tiro_boss);
    _tiro.sprite_index = spr_proj_gula; // Coloque o sprite do projétil da Gula
    _tiro.direction = point_direction(x, y - 24, obj_player.x, obj_player.y - 16);
    _tiro.speed = 3.5;
}

function scr_atk_preguica() {
    if (!instance_exists(obj_player)) return;
    var _tiro = instance_create_layer(x, y - 24, "Instances", obj_tiro_boss);
    _tiro.sprite_index = spr_proj_preguica; // Coloque o sprite do projétil da Preguiça
    _tiro.direction = point_direction(x, y - 24, obj_player.x, obj_player.y - 16);
    _tiro.speed = 3;
}

function scr_atk_demonio_base() {
    for (var _ang = 0; _ang < 360; _ang += 45) {
        var _tiro = instance_create_layer(x, y - 24, "Instances", obj_tiro_boss);
        _tiro.sprite_index = spr_proj_demonio; // Coloque o sprite do projétil do Demônio
        _tiro.direction = _ang;
        _tiro.speed = 4.5;
    }
}