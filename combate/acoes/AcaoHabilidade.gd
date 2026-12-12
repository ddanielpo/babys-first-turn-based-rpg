class_name AcaoHabilidade extends AcaoBase

var habilidade: Habilidade
var alvos: Array[AtorBase]


func _init(dono_init, habilidade_init, alvos_init) -> void:
	super(dono_init)
	habilidade = habilidade_init
	alvos = alvos_init


func pode_executar() -> bool:
	return dono.pode_usar_habilidade(habilidade)


func executar() -> void:
	if not dono.pode_usar_habilidade(habilidade):
		return

	dono.mudar_ap(-habilidade.custo)

	for alvo in alvos:
		for efeito in habilidade.efeitos:
			efeito.aplicar(dono, habilidade, alvo)
