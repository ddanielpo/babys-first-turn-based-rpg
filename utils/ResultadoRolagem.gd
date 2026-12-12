class_name ResultadoRolagem extends RefCounted

var notacao: String
var resultados: Array[int]
var bonus: int
var soma: int


@warning_ignore("shadowed_variable")
func _init(notacao: String, resultados: Array[int], bonus: int):
	self.notacao = notacao
	self.resultados = resultados
	self.bonus = bonus

	soma = resultados.reduce(
		func(x, y):
			return x + y,
		0,
	) + bonus


func to_dict_of_strings() -> Dictionary[Variant, String]:
	var dict: Dictionary

	dict.notacao = notacao
	dict.resultados = Utils.array_to_string(resultados)
	dict.bonus = str(bonus)
	dict.soma = str(soma)

	return dict


func to_string_resultado():
	return str(soma)


func to_string_notacao_e_resultado():
	return str("%s = %s" % [notacao, to_string_resultado()])
