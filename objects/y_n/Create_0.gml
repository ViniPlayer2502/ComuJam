/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
image_blend = cor1;

xscale = image_xscale;
yscale = image_yscale;

escala_txt = 1;
val_cor = 0;


minha_funcao = function()
{
   
	if(room = r_pacto)
	{
		if(Sim = true)
		{
			obj_player.vida_atual -= 1
			global.dano += 1
		}else{
		
	}
	if(room = r_pacto_1)
	{
			if(Sim = true)
		{
			
		}else{
		
	}
	}
	if(room = r_pacto_2)
	{
			if(Sim = true)
		{
			obj_player.walk_spd = obj_player.walk_spd/2
			global.cooldown -= 1
		}else{
		
	}
	}
	if(room = r_pacto_3)
	{
			if(Sim = true)
		{
			
		}else{
		
	}
	}
	}
	
	
	room_goto_next();
}