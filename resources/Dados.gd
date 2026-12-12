class_name Dados extends Resource

@export var quantidade: int
@export var faces: int
@export var bonus: int


@warning_ignore("shadowed_variable")
func _init(quantidade: int = 0, faces: int = 0, bonus: int = 0):
	self.quantidade = quantidade
	self.faces = faces
	self.bonus = bonus


func rolar() -> ResultadoRolagem:
	var resultados: Array[int]
	var notacao: String = get_notacao_sem_bonus()

	for _dado in range(quantidade):
		var resultado_temp: int = randi_range(1, faces)
		resultados.append(resultado_temp)

	var resultado_rolagem := ResultadoRolagem.new(notacao, resultados, bonus)

	Sinais.dados_rolados.emit(resultado_rolagem)

	return resultado_rolagem


func get_notacao_sem_bonus() -> String:
	return "%dd%d" % [quantidade, faces]


func get_notacao_com_bonus() -> String:
	var str_temp: String = get_notacao_sem_bonus()

	if bonus == 0:
		return str_temp

	if bonus < 0:
		return str_temp + " - %d" % [abs(bonus)]

	return str_temp + " + %d" % [abs(bonus)]
