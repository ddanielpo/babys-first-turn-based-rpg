#classe de afinidades focadas em runtime
#essa classe é diferente de AfinidadesResources pq ela pode mudar durante o decorrer da gameplay
#ex.: um personagem recebeu resistencia a fogo como recompensa de uma quest, etc
class_name AfinidadesComponente extends RefCounted

var afinidades: AfinidadesBase

func _init(afinidades_init: AfinidadesBase):
	afinidades = afinidades_init

func reacao_a_elemento(elemento: RegrasSistema.Elemento) -> AfinidadesBase.Reacao:
	if elemento in afinidades.resistencias:
		return afinidades.Reacao.RESISTENTE

	if elemento in afinidades.vulnerabilidades:
		return afinidades.Reacao.VULNERAVEL

	if elemento in afinidades.invulnerabilidades:
		return afinidades.Reacao.INVULNERAVEL

	return AfinidadesBase.Reacao.NEUTRA