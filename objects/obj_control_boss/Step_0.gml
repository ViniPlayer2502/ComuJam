timer--;
if (timer <= 0 && array_length(lista_ataques) > 0) {
    // Sorteia um script de ataque da lista e executa
    var _ataque = lista_ataques[irandom(array_length(lista_ataques) - 1)];
    _ataque();
    timer = tempo_ataque;
}

if (hp <= 0) {
    room_goto_next(); // Derrotou o chefe, já pula para a próxima arena
    instance_destroy();
}