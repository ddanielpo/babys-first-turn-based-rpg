class_name AtributoComponente extends RefCounted

signal atributo_mudou(anterior: int, atual: int)

var nome: String
var valor_maximo: int
var valor_atual: int:
	set(valor):
		var valor_temp = clampi(valor, 0, valor_maximo)

		if valor_temp != valor_atual:
			atributo_mudou.emit(valor_atual, valor_temp)
		
		valor_atual = valor_temp
		
var bonus: int:
	set(valor_atual_atributo):
		bonus = get_bonus(valor_atual_atributo)

func _init(nome_init: String, valor_maximo_init: int):
	nome = nome_init
	valor_maximo = valor_maximo_init
	valor_atual = valor_maximo_init
	bonus = valor_maximo_init

static func get_bonus(atributo: int):
	@warning_ignore("integer_division")
	return atributo / RegrasSistema.DIVISOR_ATRIBUTO