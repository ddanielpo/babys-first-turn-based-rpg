class_name Habilidade extends Resource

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


func _tem_ap_suficiente(dono: AtorAbstrato) -> bool:
    return dono.ap >= custo


func _determinar_bonus(dono: AtorAbstrato) -> int:
    #checa se atributo existe no enum Atributo
    assert(
        func():
            return AtorStats.Atributo.values().find(atributo_chave) != -1,
        "ERRO: %a" % get_stack(),
    )

    match (atributo_chave):
        AtorStats.Atributo.FOR:
            return dono.estatisticas.forca / 10
        AtorStats.Atributo.DES:
            return dono.estatisticas.destreza / 10
        AtorStats.Atributo.INT:
            return dono.estatisticas.inteligencia / 10
        AtorStats.Atributo.VON:
            return dono.estatisticas.vontade / 10
        _:
            return -1000


func aplicar_efeito(dono: AtorAbstrato, alvos: Array[AtorAbstrato]) -> void:
    # estou levando em consideracao que o efeito so vai ser no hp do AtorStats
    # ainda nao estou levando em consideracao habilidades com status effects e outros

    #CHECAR EXCESSOES. EX.: O ALVO ESTÁ CORRETO, ETC

    #TODO: PRINTAR MENSAGEM DE QUE NAO TEM AP SUFICIENTE NA UI
    if not _tem_ap_suficiente(dono):
        print("%s não possui AP suficiente para usar %s." % [dono.nomeDisplay, nome])
        return

    var efeito_local: Vector3i
    efeito_local.x = efeito.x
    efeito_local.y = efeito.y
    efeito_local.z = _determinar_bonus(dono)

    var rolagem_efeito: Dictionary = DiceRoller.roll_with_bonus(efeito_local)

    for esse_alvo in alvos:
        esse_alvo.aplicar_efeito_habilidade(self, rolagem_efeito["soma"])
