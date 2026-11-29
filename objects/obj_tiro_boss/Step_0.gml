// Some se bater na parede/chão ou sair da tela
if (place_meeting(x, y, obj_solid) || x < -50 || x > room_width + 50 || y < -50 || y > room_height + 50) {
    instance_destroy();
}