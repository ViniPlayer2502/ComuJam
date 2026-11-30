// 1. Aviso de segurar ESC para voltar ao menu
if (tempo_esc > 0) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    var _segundos = ceil((tempo_esc_max - tempo_esc) / game_get_speed(gamespeed_fps));
    var _texto = "Voltando para o menu... (" + string(_segundos) + "s)";

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(c_black);
    draw_text((_gui_w / 2) + 2, (_gui_h / 2) + 2, _texto);

    draw_set_color(c_white);
    draw_text(_gui_w / 2, _gui_h / 2, _texto);

    var _bar_w = 220;
    var _bar_h = 8;
    var _bx = (_gui_w / 2) - (_bar_w / 2);
    var _by = (_gui_h / 2) + 20;
    var _pct = clamp(tempo_esc / tempo_esc_max, 0, 1);

    draw_set_color(c_dkgray);
    draw_rectangle(_bx, _by, _bx + _bar_w, _by + _bar_h, false);
    draw_set_color(c_yellow);
    draw_rectangle(_bx, _by, _bx + (_bar_w * _pct), _by + _bar_h, false);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}

// 2. Mensagem de maldição ao derrotar o boss
if (morto) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();

    draw_set_alpha(0.85);
    draw_set_color(c_black);
    draw_rectangle(0, (_gui_h / 2) - 70, _gui_w, (_gui_h / 2) + 70, false);
    draw_set_alpha(1);

    draw_set_color(c_red);
    draw_line_width(0, (_gui_h / 2) - 70, _gui_w, (_gui_h / 2) - 70, 2);
    draw_line_width(0, (_gui_h / 2) + 70, _gui_w, (_gui_h / 2) + 70, 2);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_yellow);
    draw_text(_gui_w / 2, (_gui_h / 2) - 10, texto_maldicao);

    draw_set_color(c_ltgray);
    draw_text(_gui_w / 2, (_gui_h / 2) + 45, "Pressione ENTER para continuar...");

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    exit;
}

// 3. Barra de vida do boss no topo centralizado
var _gui_w = display_get_gui_width();
var _largura = 320;
var _altura = 16;
var _x1 = (_gui_w / 2) - (_largura / 2);
var _y1 = 34;
var _pct = clamp(hp / hp_max, 0, 1);

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(_gui_w / 2, _y1 - 20, nome_boss);
draw_set_halign(fa_left);

draw_set_color(c_dkgray);
draw_rectangle(_x1, _y1, _x1 + _largura, _y1 + _altura, false);

draw_set_color(c_red);
draw_rectangle(_x1, _y1, _x1 + (_largura * _pct), _y1 + _altura, false);

draw_set_color(c_white);
draw_rectangle(_x1, _y1, _x1 + _largura, _y1 + _altura, true);