// Este é o obj_botao (o mesmo do "Jogar" do menu), só que com outro texto e outra função.
// O código de instância roda DEPOIS do Create, então substitui o que estava lá.
texto = "Tentar de novo"

minha_funcao = function()
{
	// Se já está escurecendo, não faz de novo (evita clique duplo)
	if (instance_exists(obj_transicao)) exit

	scr_resetar_jogo()                 // volta as maldições e variáveis globais pro começo
	global.tentou_de_novo = true       // avisa a cutscene pra mostrar "Ainda bem que era um sonho..."

	var t = instance_create_depth(0, 0, -1000, obj_transicao) // escurece a tela...
	t.destino = r_cutscene2                                   // ...e vai pra cutscene
}
