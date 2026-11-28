#region/// MOVIMENTO
walk_spd = 2;

hspd = 0;
vspd = 0;

grav = 0.5;
max_fall = 10;

jump_spd = 7;
#endregion
#region/// DOUBLE JUMP
air_jump_max = 1;
air_jump = air_jump_max;
#endregion
#region/// DIREÇÃO
dir = 1;
#endregion
#region/// ATAQUE
attack_impulse = 4
attack_time = 10
attack_timer = 0
attack_cooldown = 0
#endregion
#region/// ESTADOS
enum PlayerState
{
	IDLE,
	MOVE,
	JUMP,
	FALL,
	ATTACK
}

state = PlayerState.IDLE
#endregion
#region VIDA

vida_maxima = 5
vida_atual = vida_maxima

#endregion

mostra_estado = false

