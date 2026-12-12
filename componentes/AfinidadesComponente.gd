#classe de afinidades focadas em runtime
#essa classe é diferente de AfinidadesBase pq ela pode mudar durante o decorrer da gameplay
#ex.: um personagem recebeu resistencia a fogo como recompensa de uma quest, etc
class_name AfinidadesComponente extends RefCounted

@export var vulnerabilidades: Array[RegrasSistema.Elemento]
@export var resistencias: Array[RegrasSistema.Elemento]
@export var invulnerabilidades: Array[RegrasSistema.Elemento]


func _init(afinidades_init: AfinidadesBase):
	if afinidades_init != null:
		vulnerabilidades = afinidades_init.vulnerabilidades.duplicate()
		resistencias = afinidades_init.resistencias.duplicate()
		vulnerabilidades = afinidades_init.vulnerabilidades.duplicate()

	else:
		resistencias = []
		vulnerabilidades = []
		invulnerabilidades = []


func reacao_a_elemento(elemento: RegrasSistema.Elemento) -> AfinidadesBase.Reacao:
	if elemento in resistencias:
		return AfinidadesBase.Reacao.RESISTENTE

	if elemento in vulnerabilidades:
		return AfinidadesBase.Reacao.VULNERAVEL

	if elemento in invulnerabilidades:
		return AfinidadesBase.Reacao.INVULNERAVEL

	return AfinidadesBase.Reacao.NEUTRA
