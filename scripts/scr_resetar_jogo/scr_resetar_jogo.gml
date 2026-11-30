// Volta todas as variáveis globais do jogo pro começo.
// É chamada pelo botão "Tentar de novo" da tela de morte.
//
// ATENÇÃO: os valores aqui são os mesmos do scr_variavel.
// Se alguém criar uma global nova lá, precisa colocar aqui também!
function scr_resetar_jogo()
{
	global.dano = 1
	global.cooldown = 20
	global.spd_run = 2.5

	global.pecados_restantes = [
		scr_atk_avareza,
		scr_atk_ira,
		scr_atk_gula,
		scr_atk_preguica
	];

	global.maldicao_avareza = false;
	global.maldicao_ira = false;
	global.maldicao_gula = false;
	global.maldicao_preguica = false;
}
