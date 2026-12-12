class_name Dados extends Resource

signal dados_rolados(resultado_rolagem: ResultadoRolagem)

var quantidade: int
var faces: int
var bonus: int

@warning_ignore("shadowed_variable")
func _init(quantidade: int, faces: int, bonus: int):
	self.quantidade = quantidade
	self.faces = faces
	self.bonus = bonus


func rolar() -> ResultadoRolagem:
	var resultados: Array[int]

	for _dado in range(quantidade):
		var resultado_temp: int = randi_range(1, faces)
		resultados.append(resultado_temp)

	var resultado_rolagem := ResultadoRolagem.new(resultados, bonus)
	dados_rolados.emit(resultado_rolagem)

	return resultado_rolagem


func _to_string() -> String:
	var temp_str: String

	#ta feio mas fazer o que
	if not bonus == 0:
		temp_str = "%dd%d" % [quantidade, faces]

	else:
		if bonus < 0:
			temp_str = "%dd%d - %d" % [quantidade, faces, bonus]

		else:
			temp_str = "%dd%d + %d" % [quantidade, faces, bonus]

	return temp_str
