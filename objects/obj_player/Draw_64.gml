var _escala = 1.2; // Para 30x34px, 1.2 fica proporcional (use 1 para o tamanho exato)
var _largura_coracao = sprite_get_width(spr_vida) * _escala;
var _espaco = _largura_coracao + 6; // Deixa 6px de espaço livre entre cada coração

for (var i = 0; i < vida_atual; i++) {
    draw_sprite_ext(
        spr_vida,
        0,
        20 + (i * _espaco),
        20,
        _escala,
        _escala,
        0,
        c_white,
        1
    );
}