// ===== CUTSCENE 2: ele cai no inferno, fica de joelho, fala e levanta =====
// Tem duas versões:
//   1ª vez:           cai do céu -> bate no chão -> de joelho -> "Vamos lá!" -> levanta
//   "Tentar de novo": já começa de joelho -> "Ainda bem que era um sonho..." -> levanta

escala = 3        // os desenhos são pequenos (34x36), então desenhamos 3x maiores
chao = 610        // altura (na tela) onde os pés dele param
meio_x = 640      // meio da tela (a tela tem 1280 de largura)

pos_y = chao
vel_y = 0
tremor = 0        // quando ele bate no chão a tela treme
timer = 0         // contador de frames usado pelos estados

texto_completo = ""
letras = 0        // quantas letras do texto já apareceram (efeito de máquina de escrever)

escuro = 1        // tela preta por cima (1 = tudo preto, 0 = transparente)

// Veio do botão "Tentar de novo"?
var tentou = variable_global_exists("tentou_de_novo") && global.tentou_de_novo
global.tentou_de_novo = false // já usamos, volta ao normal

if (tentou)
{
	estado = "acordando"
	sprite_atual = spr_cut_joelho
	texto_completo = "Ainda bem que era um sonho..."
}
else
{
	estado = "caindo"
	sprite_atual = spr_cut_caindo
	texto_completo = "Vamos lá!"
	pos_y = -150 // começa acima da tela
	escuro = 0
	audio_play_sound(soun_grito, 1, false)
}

frame = 0 // quadro da animação de queda

// Poeira quando ele bate no chão
poeira_tempo = 0   // quanto tempo falta pra poeira sumir (0 = sem poeira)
poeira_duracao = 40
