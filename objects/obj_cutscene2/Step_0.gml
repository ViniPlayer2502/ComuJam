// Apertar ENTER (ou clicar) pula a cutscene
if (estado != "saindo" && (keyboard_check_pressed(vk_enter) || mouse_check_button_pressed(mb_left)))
{
	estado = "saindo"
}

if (tremor > 0) tremor = tremor - 1
if (poeira_tempo > 0) poeira_tempo = poeira_tempo - 1


// ===== CAINDO =====
if (estado == "caindo")
{
	vel_y = vel_y + 0.35            // gravidade
	pos_y = pos_y + vel_y
	frame = frame + 0.25            // troca de quadro a cada 4 frames (braços se debatendo)

	if (pos_y >= chao)
	{
		pos_y = chao
		tremor = 20                 // PUM! a tela treme
		poeira_tempo = poeira_duracao // ...e sobe poeira
		sprite_atual = spr_cut_joelho
		estado = "no_chao"
		timer = 60
	}
}

// ===== ACORDANDO (versão "Tentar de novo") =====
else if (estado == "acordando")
{
	escuro = escuro - 0.02          // a tela preta vai sumindo
	if (escuro <= 0)
	{
		escuro = 0
		estado = "falando"
	}
}

// ===== CAIU, ESPERA UM POUQUINHO =====
else if (estado == "no_chao")
{
	timer = timer - 1
	if (timer <= 0) estado = "falando"
}

// ===== FALANDO (texto aparece letra por letra) =====
else if (estado == "falando")
{
	if (letras < string_length(texto_completo))
	{
		letras = letras + 0.5
	}
	else
	{
		estado = "lendo"
		timer = 90                  // 1,5 segundo pra ler
	}
}

// ===== TEMPO PRA LER =====
else if (estado == "lendo")
{
	timer = timer - 1
	if (timer <= 0)
	{
		sprite_atual = spr_cut_levantando // começa a levantar...
		estado = "levantando"
		timer = 25
	}
}

// ===== LEVANTANDO (meio do caminho) =====
else if (estado == "levantando")
{
	timer = timer - 1
	if (timer <= 0)
	{
		sprite_atual = spr_cut_empe // ...e fica em pé!
		estado = "em_pe"
		timer = 45
	}
}

// ===== EM PÉ =====
else if (estado == "em_pe")
{
	timer = timer - 1
	if (timer <= 0) estado = "saindo"
}

// ===== SAINDO (tela escurece e começa o jogo) =====
else if (estado == "saindo")
{
	escuro = escuro + 0.03
	if (escuro >= 1)
	{
		room_goto(r__sala1)
	}
}
