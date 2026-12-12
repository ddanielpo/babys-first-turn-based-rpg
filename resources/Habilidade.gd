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
	@warning_ignore_start("integer_division")
	match (atributo_chave):
		AtorStats.Atributo.FOR:
			return dono.stats.forca / AtorStats.DIVISOR_ATRIBUTO
		AtorStats.Atributo.DES:
			return dono.stats.destreza / AtorStats.DIVISOR_ATRIBUTO
		AtorStats.Atributo.INT:
			return dono.stats.inteligencia / AtorStats.DIVISOR_ATRIBUTO
		AtorStats.Atributo.VON:
			return dono.stats.vontade / AtorStats.DIVISOR_ATRIBUTO
		_:
			push_error("atributo invalido: %s" % atributo_chave)
			return 0
	@warning_ignore_restore("integer_division")


func calcular_rolagem(dono: AtorBase) -> ResultadoRolagem:
	var bonus: int = _determinar_bonus(dono)

	return Dados.new(rolagem.quantidade, rolagem.faces, bonus).rolar()
