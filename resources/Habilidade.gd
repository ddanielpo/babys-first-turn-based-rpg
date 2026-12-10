class_name Habilidade extends Resource

signal usou_habilidade(dono: AtorAbstrato)

enum Alvo {
    SI,
    UM_ALIADO,
    TODOS_ALIADOS,
    SI_OU_ALIADO,
    UM_INIMIGO,
    TODOS_INIMIGOS,
}

@export var nome: String
@export var custo: int
@export var elemento: RegrasSistema.Elemento
@export var alvo: Alvo
@export var efeito: Vector2i # xdy | 1d4| 2d4
@export var atributo_chave: AtorStats.Atributo


func _determinar_bonus(dono: AtorAbstrato) -> int:
    #checa se atributo existe no enum Atributo
    assert(
        func():
            return AtorStats.Atributo.values().find(atributo_chave) != -1,
        "ERRO: %a" % get_stack(),
    )

    match (atributo_chave):
        AtorStats.Atributo.FOR:
            return dono.stats.forca / 10
        AtorStats.Atributo.DES:
            return dono.stats.destreza / 10
        AtorStats.Atributo.INT:
            return dono.stats.inteligencia / 10
        AtorStats.Atributo.VON:
            return dono.stats.vontade / 10
        _:
            return -1000


func aplicar_efeito(dono: AtorAbstrato, alvos: Array[AtorAbstrato]) -> void:
    # estou levando em consideracao que o efeito so vai ser no hp do AtorStats
    # ainda nao estou levando em consideracao habilidades com status effects e outros

    #CHECAR EXCESSOES. EX.: O ALVO ESTÁ CORRETO, ETC
    var efeito_local: Vector3i
    efeito_local.x = efeito.x
    efeito_local.y = efeito.y
    efeito_local.z = _determinar_bonus(dono)

    var rolagem_efeito: Dictionary = DiceRoller.roll_with_bonus(efeito_local)

    dono.perder_ap(custo)

    for esse_alvo in alvos:
        esse_alvo.aplicar_efeito_habilidade(self, rolagem_efeito["soma"])

    usou_habilidade.emit(dono)
