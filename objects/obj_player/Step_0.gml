#region Teclas

var right = keyboard_check(ord("D")) || keyboard_check(vk_right)
var left = keyboard_check(ord("A")) || keyboard_check(vk_left)

var jump = keyboard_check_pressed(vk_space)
var run = keyboard_check(vk_control)

var attack = mouse_check_button_pressed(mb_left)
var interact = keyboard_check_pressed(ord("E"))

var ground = place_meeting(x,y+1,obj_solid)

var parry = mouse_check_button_pressed(mb_right);

#endregion


#region DIREÇÃO
if (right) dir = 1;
if (left) dir = -1;

image_xscale = dir * escala;
image_yscale = escala;
#endregion


#region GRAVIDADE

if (!ground)
{
	vspd += grav
	vspd = clamp(vspd,-100,max_fall)
}

#endregion


#region PULO

if (ground)
{
	air_jump = air_jump_max
}

if (jump)
{
	if (ground)
	{
		vspd = -jump_spd
	}
	else if (air_jump > 0)
	{
		vspd = -jump_spd
		air_jump --
	}
}

#endregion


#region VELOCIDADE
var spd = walk_spd;
if (run) spd = run_spd;
hspd = (right - left) * spd;
#endregion


#region COLISÃO

#region COLISÃO HORIZONTAL

if (place_meeting(x+hspd,y,obj_solid))
{
	while(!place_meeting(x+sign(hspd),y,obj_solid))
	{
		x += sign(hspd)
	}
	hspd = 0
}

x += hspd

#endregion


#region COLISÃO VERTICAL

if (place_meeting(x,y+vspd,obj_solid))
{
	while(!place_meeting(x,y+sign(vspd),obj_solid))
	{
		y += sign(vspd)
	}
	vspd = 0
}

y += vspd

#endregion

#endregion


#region ATAQUE
if (attack && attack_cooldown <= 0)
{
    state = PlayerState.ATTACK;
    image_index = 0;
    attack_timer = attack_time;

    var hit = instance_create_layer(x + (dir * 20 * escala), y, "Instances", obj_attack_box);
    hit.dir = dir;
    hit.dano = dano_player; // Passa o dano atual do player para a hitbox

    attack_cooldown = cooldown_max;
}
attack_cooldown--;


#endregion


#region MAQUINA DE ESTADO

switch(state)
{

	case PlayerState.IDLE:

	sprite_index = spr_player

	if (abs(hspd) > 0)
	state = PlayerState.MOVE

	if (!ground)
	state = PlayerState.FALL

	break



	case PlayerState.MOVE:

	if (run)
	sprite_index = spr_player_run
	else
	sprite_index = spr_player_andando

	if (abs(hspd) == 0)
	state = PlayerState.IDLE

	if (!ground)
	state = PlayerState.FALL

	break



	case PlayerState.FALL:

	if (vspd < 0)
	sprite_index = spr_player_jump
	else
	sprite_index = spr_player_caindo

	if (ground)
	state = PlayerState.IDLE

	break



	case PlayerState.ATTACK:

	sprite_index = spr_player_ataque

	hspd = dir * attack_impulse

	attack_timer --

	if (attack_timer <= 0)
	{
		state = PlayerState.IDLE
	}

	break

}

#endregion


estado = state;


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
vida_atual = clamp(vida_atual, 0, vida_maxima);
if (vida_atual <= 0) {
    room_goto(r_game_over); // morreu: vai pra tela "VOCÊ MORREU" 
    exit;
}
#endregion


#region PARRY
if (parry && parry_cooldown <= 0 && state != PlayerState.ATTACK) {
    parry_timer = parry_duracao;
    parry_cooldown = parry_cooldown_max;
}

if (parry_timer > 0) parry_timer--;
if (parry_cooldown > 0) parry_cooldown--;

#region VIDA
if (invencivel > 0) {
    invencivel--;
    image_alpha = 0.5;
} else {
    image_alpha = 1;
}

// Feedback visual: player brilha em azul-ciano durante os frames ativos do parry
image_blend = (parry_timer > 0) ? c_aqua : c_white;

// 1. PARRY EM PROJÉTEIS (área levemente à frente do player para facilitar o timing)
if (parry_timer > 0) {
    var _tiro_parry = collision_circle(x + (dir * 12), y, 26, obj_tiro_boss, false, true);
    if (_tiro_parry != noone && !_tiro_parry.refletido) {
        _tiro_parry.refletido = true;
        _tiro_parry.direction += 180; // Inverte a direção
        _tiro_parry.image_angle = _tiro_parry.direction;
        _tiro_parry.speed *= 1.8;     // Devolve o tiro mais rápido
        _tiro_parry.image_blend = c_aqua;

        parry_timer = 0;
        parry_cooldown = 0;  // Reseta para permitir parrys seguidos
        attack_cooldown = 0; // Libera contra-ataque imediato
        invencivel = 15;
    }
}

// Dano normal caso um projétil não rebatido acerte o corpo
var _tiro = instance_place(x, y, obj_tiro_boss);
if (_tiro != noone && !_tiro.refletido && invencivel <= 0) {
    vida_atual -= dano_recebido;
    invencivel = 60;
    instance_destroy(_tiro);
}

// 2. PARRY CORPO A CORPO (ex: investida da Ira ou contato com o chefe)
var _boss_encostou = instance_place(x, y, obj_control_boss);
var _boss_vivo = (_boss_encostou != noone) && (!variable_instance_exists(_boss_encostou, "morto") || !_boss_encostou.morto);

if (_boss_vivo) {
    if (parry_timer > 0) {
        _boss_encostou.dash_spd = -dir * 8; // Empurra o chefe para trás
        _boss_encostou.timer += 60;         // Atordoa/atrasa o próximo ataque em 1s
        _boss_encostou.hp -= dano_player;   // Dano de contra-ataque

        parry_timer = 0;
        parry_cooldown = 0;
        attack_cooldown = 0;
        invencivel = 30;
    } else if (invencivel <= 0) {
        vida_atual -= dano_recebido;
        invencivel = 60;
    }
}

vida_atual = clamp(vida_atual, 0, vida_maxima);
if (vida_atual <= 0) room_goto(r_game_over); // morreu: vai pra tela "VOCÊ MORREU"
#endregion

#endregion