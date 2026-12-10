class_name Pocao extends ItemBase

@export var habilidade: Habilidade


func aplicar_efeito(dono: AtorAbstrato, alvo: AtorAbstrato) -> void:
    # estou levando em consideracao que o efeito so vai ser no hp do AtorStats
    # ainda nao estou levando em consideracao habilidades com status effects e outros

    #CHECAR EXCESSOES. EX.: O ALVO ESTÁ CORRETO, ETC

    var rolagem_efeito: Dictionary = DiceRoller.roll_without_bonus(habilidade.efeito)

    for esse_alvo in alvo:
        esse_alvo.aplicar_efeito_habilidade(habilidade, rolagem_efeito["soma"])
