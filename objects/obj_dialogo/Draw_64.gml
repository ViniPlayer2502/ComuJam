var _guil = display_get_gui_width();
var _guia = display_get_gui_height();

draw_self()

var _xx = 0;
var _yy = _guia - 200;
var _c = c_gray;
draw_set_font(Font_m5x7);
draw_rectangle_colour(_xx, _yy, _guia, _guil, _c, _c, _c, _c, false);
draw_text_ext(_xx + 32, _yy + 32, texto[pagina], 32, _guil - 64);