@abstract class_name AtorAbstrato extends RefCounted

signal hp_mudou
signal ap_mudou
signal foi_alvo_ataque
signal vulneravel
signal resistente
signal invulneravel
signal usou_habilidade(habilidade: Habilidade)

@export var stats: AtorStats
#TEM QUE INICIALIZAR HP E AP QUANDO INSTANCIAR
var hp: int = stats.max_hp
var ap: int = stats.max_ap

func tomar_dano(dano: int, elemento: RegrasSistema.Elemento):
    var vulnerabilidades: Array[RegrasSistema.Elemento] = self.stats.vulnerabilidades
    var resistencias: Array[RegrasSistema.Elemento] = self.stats.resistencias
    var invulnerabilidades: Array[RegrasSistema.Elemento] = self.stats.invulnerabilidades

    foi_alvo_ataque.emit()

    #region CHECANDO VULNERABILIDADE, RESISTENCIA E INVULNERABILIDADE
    if elemento in stats.invulnerabilidades:
        invulneravel.emit()
        return

    if elemento in stats.vulnerabilidades:
        dano *= 2
        vulneravel.emit()

    elif elemento in stats.resistencias:
        dano /= 2
        resistente.emit()
    #endregion

    if hp - dano < 0:
        hp = 0
    else:
        hp -= dano

    hp_mudou.emit()


func recuperar_vida(qnt: int):
    var max_hp = self.stats.max_hp

    if hp + qnt > max_hp:
        hp = max_hp
    else:
        hp += qnt

    hp_mudou.emit()

func perder_ap(qnt: int) -> void:
    if ap - qnt < 0:
        ap = 0

    else:
        ap -= qnt

    ap_mudou.emit()

func recuperar_ap(qnt: int) -> void:
    if ap + qnt > stats.max_ap:
        ap = stats.max_ap

    else:
        ap += qnt

    ap_mudou.emit()

func aplicar_efeito_habilidade(habilidade: Habilidade, rolagem: int):
    if (
        habilidade.elemento == RegrasSistema.Elemento.VIDA
        and not self.stats.tipo == AtorStats.Tipo.MORTO_VIVO
    ):
        recuperar_vida(rolagem)

    else:
        tomar_dano(rolagem, habilidade.elemento)


func _tem_ap_suficiente(custo: int) -> bool:
    return ap >= custo

func usar_habilidade(habilidade: Habilidade, alvos: Array[AtorAbstrato]) -> void:
    #TODO: PRINTAR MENSAGEM DE QUE NAO TEM AP SUFICIENTE NA UI
    if not _tem_ap_suficiente(habilidade.custo):
        print(
            "%s não possui AP suficiente para usar %s."
            % [stats.nome_display, habilidade.nome]
        )
        return   

    #isso vai disparar mesmo se o dono nao conseguir usar a habilidade
    usou_habilidade.emit(habilidade)

    habilidade.aplicar_efeito(self, alvos)