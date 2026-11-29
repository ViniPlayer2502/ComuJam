#region Teclas

var right = keyboard_check(ord("D")) || keyboard_check(vk_right)
var left = keyboard_check(ord("A")) || keyboard_check(vk_left)

var jump = keyboard_check_pressed(vk_space)
var run = keyboard_check(vk_control)

var attack = mouse_check_button_pressed(mb_left)
var interact = keyboard_check_pressed(ord("E"))

var ground = place_meeting(x,y+1,obj_solid)

#endregion


#region DIREÇÃO

if (right) dir = 1
if (left) dir = -1

image_xscale = dir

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

var spd = walk_spd

if (run) spd = global.spd_run

hspd = (right - left) * spd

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
	state = PlayerState.ATTACK
	image_index = 0

	attack_timer = attack_time

	// CRIA A HITBOX NA DIREÇÃO DO PLAYER
	var hit = instance_create_layer( x + (dir * 20), y, "Instances", obj_attack_box)

	hit.dir = dir

	attack_cooldown = global.cooldown
}

attack_cooldown --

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


#region INTERAÇÃO



#endregion


#region CAMERA SUAVE

var cam = view_camera[0]

var cx = camera_get_view_x(cam)
var cy = camera_get_view_y(cam)

cx += ((x - camera_get_view_width(cam)/2) - cx) * 0.1
cy += ((y - camera_get_view_height(cam)/2) - cy) * 0.1

camera_set_view_pos(cam,cx,cy)

#endregion

#region VIDA

vida_atual = clamp(vida_atual, 0, vida_maxima);

if (vida_atual <= 0) 
{
    room_restart();
}
	
if(place_meeting( x,y,Obj_inimigo and Obj_inimigo_1))
{
	vida_atual -= 1
	mask_index = Sprite7
}else{
	mask_index = spr_player_hitbox
}

#endregion