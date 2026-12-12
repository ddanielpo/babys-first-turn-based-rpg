class_name EfeitoDano extends Efeito


func aplicar(dono: AtorBase, habilidade: Habilidade, alvo: AtorBase) -> void:
	var rolagem: ResultadoRolagem = habilidade.calcular_rolagem(dono)
	alvo.tomar_dano(rolagem.soma, habilidade.elemento)
