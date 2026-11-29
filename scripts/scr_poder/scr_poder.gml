function scr_atk_avareza() {
    if (!instance_exists(obj_player)) return;
    var _dir = point_direction(x, y, obj_player.x, obj_player.y);
    
    for (var i = -2; i <= 2; i++) {
        var _tiro = instance_create_layer(x, y, "Instances", obj_tiro_boss);
        _tiro.direction = _dir + (i * 15);
        _tiro.speed = 5;
        _tiro.image_blend = c_yellow;
    }
}

function scr_atk_ira() {
    if (!instance_exists(obj_player)) return;
    direction = point_direction(x, y, obj_player.x, obj_player.y);
    speed = 12;
}

function scr_atk_gula() {
    if (!instance_exists(obj_player)) return;
    var _tiro = instance_create_layer(x, y, "Instances", obj_tiro_boss);
    _tiro.direction = point_direction(x, y, obj_player.x, obj_player.y);
    _tiro.speed = 3.5;
    _tiro.image_xscale = 2.5;
    _tiro.image_yscale = 2.5;
    _tiro.image_blend = c_lime;
}

function scr_atk_preguica() {
    if (!instance_exists(obj_player)) return;
    instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_zona_sono);
}

function scr_atk_demonio_base() {
    for (var _ang = 0; _ang < 360; _ang += 45) {
        var _tiro = instance_create_layer(x, y, "Instances", obj_tiro_boss);
        _tiro.direction = _ang;
        _tiro.speed = 4.5;
        _tiro.image_blend = c_red;
    }
}