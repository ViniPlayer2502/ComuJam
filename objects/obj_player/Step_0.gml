#region Teclas

var right = keyboard_check(ord("D")) || keyboard_check(vk_right);
var left = keyboard_check(ord("A")) || keyboard_check(vk_left);

var jump = keyboard_check_pressed(vk_space);
var run = keyboard_check(vk_control);
var dash = keyboard_check_pressed(vk_shift);
var crouch = keyboard_check(ord("S")) || keyboard_check(vk_down);

var attack = mouse_check_button_pressed(mb_left);
var interact = keyboard_check_pressed(ord("E"));

var ground = place_meeting(x, y + 1, obj_solid);

#endregion


#region DIREÇÃO
if (dash_timer <= 0) {
    if (right) dir = 1;
    if (left) dir = -1;
}

image_xscale = dir * escala;
image_yscale = escala;
#endregion


#region AGACHAR
// Testa com a máscara em pé se há teto impedindo o player de levantar
var _mask_anterior = mask_index;
mask_index = spr_player;
var _tem_teto = place_meeting(x, y, obj_solid);
mask_index = _mask_anterior;

if (ground && dash_timer <= 0 && state != PlayerState.ATTACK)
{
    if (crouch)
    {
        agachado = true;
    }
    else if (!_tem_teto)
    {
        agachado = false;
    }
}
else if (!_tem_teto)
{
    agachado = false;
}

// Diminui a hitbox enquanto agachado para passar por passagens baixas
mask_index = agachado ? spr_player_agachado : spr_player;
#endregion


#region GRAVIDADE

if (!ground && dash_timer <= 0)
{
    vspd += grav;
    vspd = clamp(vspd, -100, max_fall);
}

#endregion


#region PULO

if (ground)
{
    air_jump = air_jump_max;
}

var _pulo_atual = (room == r__sala3 || room == r__sala5) ? jump_spd * 1.25 : jump_spd;

if (jump && dash_timer <= 0 && !agachado)
{
    if (ground)
    {
        vspd = -_pulo_atual;
    }
    else if (air_jump > 0)
    {
        vspd = -_pulo_atual;
        air_jump--;
    }
}

#endregion


#region VELOCIDADE
var spd = walk_spd;
if (agachado) spd = crouch_spd;
else if (run) spd = run_spd;

hspd = (right - left) * spd;
#endregion


#region DASH
if (dash_cooldown > 0) dash_cooldown--;

if (dash && dash_cooldown <= 0 && dash_timer <= 0 && state != PlayerState.ATTACK && !agachado)
{
    dash_timer = dash_duracao;
    dash_cooldown = dash_cooldown_max;
    dash_dir = dir;
    invencivel = max(invencivel, dash_duracao + 2);
}

if (dash_timer > 0)
{
    dash_timer--;
    hspd = dash_dir * dash_spd;
    vspd = 0;
}
#endregion


#region COLISÃO

#region COLISÃO HORIZONTAL

if (place_meeting(x + hspd, y, obj_solid))
{
    while (!place_meeting(x + sign(hspd), y, obj_solid))
    {
        x += sign(hspd);
    }
    hspd = 0;
}

x += hspd;

#endregion


#region COLISÃO VERTICAL

if (place_meeting(x, y + vspd, obj_solid))
{
    while (!place_meeting(x, y + sign(vspd), obj_solid))
    {
        y += sign(vspd);
    }
    vspd = 0;
}

y += vspd;

#endregion

#endregion


#region ATAQUE
if (attack && attack_cooldown <= 0 && dash_timer <= 0 && !agachado)
{
    state = PlayerState.ATTACK;
    image_index = 0;
    attack_timer = attack_time;

    var hit = instance_create_layer(x + (dir * 20 * escala), y, layer, obj_attack_box);
    hit.dir = dir;
    hit.dano = dano_player;

    attack_cooldown = cooldown_max;
}
if (attack_cooldown > 0) attack_cooldown--;

#endregion


#region MAQUINA DE ESTADO
image_speed = 1;

switch (state)
{
    case PlayerState.IDLE:
        sprite_index = spr_player;

        if (agachado)
            state = PlayerState.CROUCH;
        else if (abs(hspd) > 0)
            state = PlayerState.MOVE;

        if (!ground)
            state = PlayerState.FALL;
        break;

    case PlayerState.MOVE:
        if (run)
            sprite_index = spr_player_run;
        else
            sprite_index = spr_player_andando;

        if (agachado)
            state = PlayerState.CROUCH;
        else if (abs(hspd) == 0)
            state = PlayerState.IDLE;

        if (!ground)
            state = PlayerState.FALL;
        break;

    case PlayerState.CROUCH:
        sprite_index = spr_player_agachado;
        image_speed = (abs(hspd) > 0) ? 1 : 0; // Pausa a animação se ficar parado agachado

        if (!agachado)
            state = ground ? PlayerState.IDLE : PlayerState.FALL;
        break;

    case PlayerState.FALL:
        if (vspd < 0)
            sprite_index = spr_player_jump;
        else
            sprite_index = spr_player_caindo;

        if (ground)
            state = agachado ? PlayerState.CROUCH : PlayerState.IDLE;
        break;

    case PlayerState.ATTACK:
        sprite_index = spr_player_ataque;

        hspd = dir * attack_impulse;
        attack_timer--;

        if (attack_timer <= 0)
        {
            state = PlayerState.IDLE;
        }
        break;
}

estado = state;

#endregion


#region INTERAÇÃO

#endregion


#region VIDA

if (invencivel > 0) {
    invencivel--;
    image_alpha = 0.5;
} else {
    image_alpha = 1;
}

var _tiro = instance_place(x, y, obj_tiro_boss);
var _boss_encostou = instance_place(x, y, obj_control_boss);
var _boss_vivo = (_boss_encostou != noone) && (!variable_instance_exists(_boss_encostou, "morto") || !_boss_encostou.morto);

if (invencivel <= 0 && (_boss_vivo || _tiro != noone)) {
    vida_atual -= dano_recebido;
    invencivel = 60;
    if (_tiro != noone) instance_destroy(_tiro);
}

vida_atual = clamp(vida_atual, 0, vida_maxima);
if (vida_atual <= 0) {
    room_goto(r_game_over);
    exit;
}
#endregion


if (keyboard_check_pressed(vk_f11)) {
    window_set_fullscreen(!window_get_fullscreen());
}