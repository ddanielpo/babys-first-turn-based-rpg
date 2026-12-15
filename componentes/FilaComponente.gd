class_name FilaComponente extends RefCounted

enum Posicao{
	FRENTE,
	TRAS,
}

var posicao: Posicao

func _init(posicao_init: Posicao) -> void:
	posicao = posicao_init