class_name ResultadoRolagem extends RefCounted

var resultados: Array[int]
var bonus: int
var soma: int

@warning_ignore("shadowed_variable")
func _init(resultados: Array[int], bonus: int):
	self.resultados = resultados
	self.bonus = bonus

	soma = resultados.reduce(
		func(x, y):
			return x + y,
		0,
	)


func to_dict_of_strings() -> Dictionary:
	var dict: Dictionary

	dict.resultados = Utils.array_to_string(resultados)
	dict.bonus = str(bonus)
	dict.soma = str(soma)

	return dict

func to_string_resultado():
	return str(soma)