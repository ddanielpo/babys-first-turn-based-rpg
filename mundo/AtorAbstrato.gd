@abstract class_name AtorAbstrato extends CharacterBody2D

signal hp_mudou
signal ap_mudou
signal foi_alvo_ataque
signal vulneravel
signal resistente
signal invulneravel

@export var estatisticas: AtorStats
@export var hp: int
@export var ap: int


func tomar_dano(dano: int, elemento: RegrasSistema.Elemento):
    var vulnerabilidades: Array[RegrasSistema.Elemento] = self.estatisticas.vulnerabilidades
    var resistencias: Array[RegrasSistema.Elemento] = self.estatisticas.resistencias
    var invulnerabilidades: Array[RegrasSistema.Elemento] = self.estatisticas.invulnerabilidades

    foi_alvo_ataque.emit()

    #region CHECANDO VULNERABILIDADE, RESISTENCIA E INVULNERABILIDADE
    if vulnerabilidades.find(elemento) != -1:
        dano *= 2
        vulneravel.emit()

    elif resistencias.find(elemento):
        dano /= 2
        resistente.emit()

    elif invulnerabilidades.find(elemento):
        invulneravel.emit()
        return
    #endregion

    if hp - dano < 0:
        hp = 0
    else:
        hp -= dano

    hp_mudou.emit()


func recuperar_vida(qnt: int):
    var max_hp = self.estatisticas.max_hp

    if hp + qnt > max_hp:
        hp = max_hp
    else:
        hp += qnt


func aplicar_efeito_habilidade(habilidade: Habilidade, rolagem: int):
    if (
        habilidade.elemento == RegrasSistema.Elemento.VIDA
        and not self.estatisticas.tipo == AtorStats.Tipo.MORTO_VIVO
    ):
        recuperar_vida(rolagem)

    else:
        tomar_dano(rolagem, habilidade.elemento)
