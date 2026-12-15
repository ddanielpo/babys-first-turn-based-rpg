class_name Habilidade extends Resource

enum Alvo {
	SI = 0,
	UM_ALIADO = 1,
	TODOS_ALIADOS = 2,
	SI_OU_ALIADO = 3,
	UM_INIMIGO = 4,
	TODOS_INIMIGOS = 5,
}

@export var nome: String
@export var custo: int
@export var elemento: RegrasSistema.Elemento
@export var alvo: Alvo
@export var efeitos: Array[Efeito]
@export var rolagem: Dados
@export var atributo_chave: AtorStats.Atributo


func _determinar_bonus(dono: AtorBase) -> int:
	match (atributo_chave):
		AtorStats.Atributo.FOR:
			return dono.forca.bonus
		AtorStats.Atributo.DES:
			return dono.destreza.bonus
		AtorStats.Atributo.INT:
			return dono.inteligencia.bonus
		AtorStats.Atributo.VON:
			return dono.vontade.bonus
		_:
			push_error("atributo invalido: %s" % atributo_chave)
			return 0


func calcular_rolagem(dono: AtorBase) -> ResultadoRolagem:
	var bonus: int = _determinar_bonus(dono)

	return Dados.new(rolagem.quantidade, rolagem.faces, bonus).rolar()
