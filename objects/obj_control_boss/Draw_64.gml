if (morto) exit;

var _gui_w = display_get_gui_width();

var _largura = 320;
var _altura = 16;
var _x1 = (_gui_w / 2) - (_largura / 2);
var _y1 = 34; // Fica no topo da tela
var _pct = clamp(hp / hp_max, 0, 1);

// Nome do chefe centralizado acima da barra
draw_set_halign(fa_center);
draw_set_color(c_white);
draw_text(_gui_w / 2, _y1 - 20, nome_boss);
draw_set_halign(fa_left);

// Fundo da barra
draw_set_color(c_dkgray);
draw_rectangle(_x1, _y1, _x1 + _largura, _y1 + _altura, false);

// Vida atual
draw_set_color(c_red);
draw_rectangle(_x1, _y1, _x1 + (_largura * _pct), _y1 + _altura, false);

// Borda branca
draw_set_color(c_white);
draw_rectangle(_x1, _y1, _x1 + _largura, _y1 + _altura, true);