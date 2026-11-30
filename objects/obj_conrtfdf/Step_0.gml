// Vai para a próxima sala quando acabar (ou se o player apertar ENTER para pular)
if (layer_sequence_is_finished(minha_seq) || keyboard_check_pressed(vk_enter)) {
    room_goto_next(); // Troque pelo nome da sala de destino
}