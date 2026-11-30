// Este é o obj_botao (o mesmo do "Jogar" do menu), só que com outro texto e outra função.
// O código de instância roda DEPOIS do Create, então substitui o que estava lá.
texto = "Tentar de novo"

minha_funcao = function()
{
	scr_resetar_jogo()     // volta as maldições e variáveis globais pro começo
	room_goto(r__sala1)    // recomeça da fase 1 (sem a cutscene)
}
