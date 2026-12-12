class_name EfeitoCura extends Efeito


func aplicar(dono: AtorBase, habilidade: Habilidade, alvo: AtorBase) -> void:
	var rolagem: ResultadoRolagem = habilidade.calcular_rolagem(dono)
	alvo.recuperar_vida(rolagem.soma)
