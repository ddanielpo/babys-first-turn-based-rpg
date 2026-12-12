class_name AtorBase extends RefCounted

signal morreu
signal foi_alvo_ataque
signal vulneravel
signal resistente
signal invulneravel
signal usou_habilidade(habilidade: Habilidade)

@export var stats: AtorStats
#TEM QUE INICIALIZAR HP E AP QUANDO INSTANCIAR
var hp: RecursoComponente
var ap: RecursoComponente

func _init(stats_init: AtorStats):
	stats = stats_init
	hp = RecursoComponente.new(stats.max_hp)
	ap = RecursoComponente.new(stats.max_ap)

func tomar_dano(dano: int, elemento: RegrasSistema.Elemento):
	var vulnerabilidades: Array[RegrasSistema.Elemento] = self.stats.vulnerabilidades
	var resistencias: Array[RegrasSistema.Elemento] = self.stats.resistencias
	var invulnerabilidades: Array[RegrasSistema.Elemento] = self.stats.invulnerabilidades

	foi_alvo_ataque.emit()

 	#region CHECANDO VULNERABILIDADE, RESISTENCIA E INVULNERABILIDADE
	if elemento in stats.invulnerabilidades:
		invulneravel.emit()
		return

	if elemento in stats.vulnerabilidades:
		dano *= 2
		vulneravel.emit()

	elif elemento in stats.resistencias:
		dano /= 2
		resistente.emit()
	#endregion
	hp.atual -= dano


func recuperar_vida(qnt: int):
	hp.atual += qnt	


func mudar_ap(qnt: int):
	ap.atual += qnt


func aplicar_efeito_habilidade(habilidade: Habilidade, rolagem: int):
	if (
		habilidade.elemento == RegrasSistema.Elemento.VIDA
		and not self.stats.tipo == AtorStats.Tipo.MORTO_VIVO
	):
		recuperar_vida(rolagem)

	else:
		tomar_dano(rolagem, habilidade.elemento)


func _tem_ap_suficiente(custo: int) -> bool:
	return ap >= custo


func usar_habilidade(habilidade: Habilidade, alvos: Array[AtorBase]) -> void:
	#TODO: PRINTAR MENSAGEM DE QUE NAO TEM AP SUFICIENTE NA UI
	if not _tem_ap_suficiente(habilidade.custo):
		print(
			"%s não possui AP suficiente para usar %s."
			% [stats.nome_display, habilidade.nome]
		)
		return

	#isso vai disparar mesmo se o dono nao conseguir usar a habilidade
	usou_habilidade.emit(habilidade)

	habilidade.aplicar_efeito(self, alvos)
