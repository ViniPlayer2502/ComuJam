// Draw GUI: desenha na TELA (não no mundo do jogo), então fica sempre no lugar certo
var meio_x = display_get_gui_width() / 2

draw_set_alpha(alpha)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fnt_exemplo_botao)

// Sombra (preta, um pouco deslocada) + texto vermelho por cima
draw_set_colour(c_black)
draw_text_transformed(meio_x + 4, 204, "VOCÊ MORREU", 3, 3, 0)
draw_set_colour(c_red)
draw_text_transformed(meio_x, 200, "VOCÊ MORREU", 3, 3, 0)

// Volta tudo ao normal pra não atrapalhar outros desenhos
draw_set_alpha(1)
draw_set_colour(c_white)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_font(-1)
