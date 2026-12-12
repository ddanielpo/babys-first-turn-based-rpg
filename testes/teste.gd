extends Node

signal continuar

var stats_guarda: Resource
var ator_guarda_aliado: AtorBase
var ator_guarda_inimigo: AtorBase


func _ready() -> void:
	continuar.connect(_on_continuar)
	Sinais.dados_rolados.connect(_on_dados_rolados)

	stats_guarda = load("res://data/atores/guarda_teste.tres")

	ator_guarda_aliado = AtorBase.new(stats_guarda)
	ator_guarda_aliado.nome = "Guarda Aliado"

	ator_guarda_inimigo = AtorBase.new(stats_guarda)
	ator_guarda_inimigo.hp.atual = 0
	ator_guarda_inimigo.nome = "Guarda Inimigo"

	print(
		"ator_guarda_aliado hp: %d/%d"
		% [ator_guarda_aliado.hp.atual, ator_guarda_aliado.hp.maximo]
	)

	print(
		"ator_guarda_inimigo hp: %d/%d"
		% [ator_guarda_inimigo.hp.atual, ator_guarda_inimigo.hp.maximo]
	)


func _on_dados_rolados(resultado: ResultadoRolagem):
	print(resultado.to_string_notacao_e_resultado())
	print(resultado.resultados)


func _on_continuar():
	var arr: Array[AtorBase] = [ator_guarda_inimigo]

	AcaoHabilidade.new(ator_guarda_aliado, ator_guarda_aliado.stats.habilidades.get(0), arr).executar()

	print(
		"ator_guarda_aliado hp: %d/%d"
		% [ator_guarda_aliado.hp.atual, ator_guarda_aliado.hp.maximo]
	)

	print(
		"ator_guarda_inimigo hp: %d/%d"
		% [ator_guarda_inimigo.hp.atual, ator_guarda_inimigo.hp.maximo]
	)


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Tecla Enter"):
		continuar.emit()
