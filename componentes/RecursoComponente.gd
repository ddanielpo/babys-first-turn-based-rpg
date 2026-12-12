# componente para recursos finitos que nao podem ficar abaixo de 0
# ex: hp e ap

class_name RecursoComponente extends RefCounted

signal mudou(atual: int, max: int)

var maximo: int
var atual: int:
	set(valor): 
		atual = clampi(valor, 0, maximo)
		mudou.emit(atual, maximo)

func _init(maximo_inicial: int) -> void:
	maximo = maximo_inicial
	atual = maximo_inicial
