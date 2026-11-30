// ===== AJUSTAR À TELA =====
// A cutscene foi feita pra uma tela de 1280x720. Se o jogo estiver maior (ex: tela cheia 1920x1080),
// a gente "estica" tudo do mesmo jeito, mantendo o formato (sobra faixa preta se a tela for diferente).
var tela_l = display_get_gui_width()
var tela_a = display_get_gui_height()
var esc_tela = min(tela_l / 1280, tela_a / 720)
var sobra_x = (tela_l - 1280 * esc_tela) / 2
var sobra_y = (tela_a - 720 * esc_tela) / 2

draw_set_colour(c_black)
draw_rectangle(0, 0, tela_l, tela_a, false) // fundo preto atrás de tudo
draw_set_colour(c_white)

// A partir daqui, tudo que for desenhado é aumentado/movido pra caber na tela
matrix_set(matrix_world, matrix_build(sobra_x, sobra_y, 0, 0, 0, 0, esc_tela, esc_tela, 1))

// Tremor: empurra tudo uns pixels pra um lado aleatório
var tx = 0
var ty = 0
if (tremor > 0)
{
	tx = irandom_range(-tremor, tremor) / 2
	ty = irandom_range(-tremor, tremor) / 2
}

// ===== FUNDO (caverna) =====
// A imagem tem 2000x801. Aumenta/diminui pra ocupar a altura da tela e centraliza.
var esc_fundo = 720 / sprite_get_height(spr_cut_fundo)
var largura_fundo = sprite_get_width(spr_cut_fundo) * esc_fundo
draw_sprite_ext(spr_cut_fundo, 0, 640 - largura_fundo / 2 + tx, ty, esc_fundo, esc_fundo, 0, c_white, 1)

// ===== PERSONAGEM =====
var quadro = 0
if (sprite_atual == spr_cut_caindo) quadro = floor(frame) mod sprite_get_number(spr_cut_caindo)
draw_sprite_ext(sprite_atual, quadro, meio_x + tx, pos_y + ty, escala, escala, 0, c_white, 1)

// ===== POEIRA (em volta dele, espalhando e sumindo) =====
if (poeira_tempo > 0)
{
	var progresso = 1 - poeira_tempo / poeira_duracao       // vai de 0 até 1
	var esc_poeira = escala * (0.8 + progresso * 0.6)        // cresce um pouco
	var alpha_poeira = 1 - progresso                          // e vai sumindo
	draw_sprite_ext(spr_cut_poeira, 0, meio_x + tx, pos_y + ty, esc_poeira, esc_poeira, 0, c_white, alpha_poeira)
}

// ===== CAIXA DE TEXTO =====
if (letras > 0)
{
	var txt = string_copy(texto_completo, 1, floor(letras))

	draw_set_alpha(0.75)
	draw_set_colour(c_black)
	draw_rectangle(140, 70, 1140, 170, false)
	draw_set_alpha(1)

	draw_set_font(fnt_exemplo_botao)
	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)
	draw_set_colour(c_white)
	draw_text_transformed(640, 120, txt, 1.5, 1.5, 0)
}

// Para de esticar (volta ao normal)
matrix_set(matrix_world, matrix_build_identity())

// ===== TELA PRETA (pra escurecer / clarear) =====
if (escuro > 0)
{
	draw_set_alpha(escuro)
	draw_set_colour(c_black)
	draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false)
}

// Volta tudo ao normal
draw_set_alpha(1)
draw_set_colour(c_white)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_font(-1)
