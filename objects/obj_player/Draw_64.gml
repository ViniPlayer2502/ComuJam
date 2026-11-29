var _escala = 3;            // Aumente ou diminua esse valor para ajustar o tamanho
var _espaco = 18 * _escala; // Distância entre um coração e outro
var _x_inicial = 20;
var _y_inicial = 20;

// O loop para na vida_atual: quando você toma dano, os corações perdidos param de ser desenhados
for (var i = 0; i < vida_atual; i++) {
    draw_sprite_ext(
        spr_vida, // Troque pelo nome exato do seu sprite de coração
        0,
        _x_inicial + (i * _espaco),
        _y_inicial,
        _escala,
        _escala,
        0,
        c_white,
        1
    );
}