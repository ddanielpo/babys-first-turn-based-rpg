class_name AtorBase extends RefCounted

signal morreu
signal foi_alvo_ataque
signal reagiu_a_elemento(elemento: RegrasSistema.Elemento, reacao: AfinidadesBase.Reacao)
signal usou_habilidade(habilidade: Habilidade)
signal nao_pode_usar_habilidade(habilidade)
signal mudou_fila(antes: FilaComponente.Posicao, agora: FilaComponente.Posicao)

var stats: AtorStats
var nome: String
var hp: RecursoComponente
var ap: RecursoComponente
var forca: AtributoComponente
var destreza: AtributoComponente
var inteligencia: AtributoComponente
var vontade: AtributoComponente
var posicao: FilaComponente
var afinidades: AfinidadesComponente


func _init(stats_init: AtorStats):
	stats = stats_init
	nome = stats.nome_display
	hp = RecursoComponente.new(stats.max_hp)
	ap = RecursoComponente.new(stats.max_ap)

	forca = AtributoComponente.new("Força", stats.forca_inicial)
	destreza = AtributoComponente.new("Destreza", stats.destreza_inicial)
	inteligencia = AtributoComponente.new("Inteligência", stats.inteligencia_inicial)
	vontade = AtributoComponente.new("Vontade", stats.vontade_inicial)

	afinidades = AfinidadesComponente.new(stats.afinidades_base)
	posicao = FilaComponente.new(stats.posicao_padrao)


func tomar_dano(dano: int, elemento: RegrasSistema.Elemento):
	var reacao := afinidades.reacao_a_elemento(elemento)

	foi_alvo_ataque.emit()

	match (reacao):
		AfinidadesBase.Reacao.INVULNERAVEL:
			reagiu_a_elemento.emit(elemento, AfinidadesBase.Reacao.INVULNERAVEL)
			return
		AfinidadesBase.Reacao.RESISTENTE:
			reagiu_a_elemento.emit(elemento, AfinidadesBase.Reacao.RESISTENTE)
			dano /= 2
		AfinidadesBase.Reacao.VULNERAVEL:
			reagiu_a_elemento.emit(elemento, AfinidadesBase.Reacao.VULNERAVEL)
			dano *= 2

	hp.atual -= dano
	if hp.atual == 0:
		morreu.emit()


func recuperar_vida(qnt: int):
	hp.atual += qnt


func mudar_ap(qnt: int):
	ap.atual += qnt

# func aplicar_efeito_habilidade(habilidade: Habilidade, rolagem: int):
# 	if (
# 		habilidade.elemento == RegrasSistema.Elemento.VIDA
# 		and not self.stats.tipo == AtorStats.Tipo.MORTO_VIVO
# 	):
# 		recuperar_vida(rolagem)

# 	else:
# 		tomar_dano(rolagem, habilidade.elemento)


func pode_usar_habilidade(habilidade: Habilidade) -> bool:
	return ap.atual >= habilidade.custo

# func usar_habilidade(habilidade: Habilidade, alvos: Array[AtorBase]) -> void:
# 	#TODO: PRINTAR MENSAGEM DE QUE NAO TEM AP SUFICIENTE NA UI
# 	if not pode_usar_habilidade(habilidade):
# 		nao_pode_usar_habilidade.emit(habilidade)
# 		return

# 	usou_habilidade.emit(habilidade)

# 	habilidade.aplicar_efeito(self, alvos)


func print_stats_info():
	stats.print_info()


func print_info() -> void:
	self.print_stats_info()

	print("nome: " + nome)
	print("hp: %d" % hp.atual)
	print("ap: %d" % ap.atual)

	#return "\n".join(props)
