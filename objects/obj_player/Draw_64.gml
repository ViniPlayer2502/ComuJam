#region Desenhar Vida

var espacamento = 40;
var pos_x_inicial = 20;
var pos_y = 20;

for (var i = 0; i < vida_maxima; i++) {
    var frame = 0;
    
    if (i >= vida_atual) {
        frame = 1;
    } else {
        frame = 0;
    }
    
    var pos_x_coracao = pos_x_inicial + (i * espacamento);
    
    draw_sprite(spr_vida, frame, pos_x_coracao, pos_y);
}

#endregion