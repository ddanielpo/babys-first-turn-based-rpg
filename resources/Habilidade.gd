class_name Habilidade extends Resource

enum Alvo {SI, UM_INIMIGO, TODOS_INIMIGOS, UM_ALIADO, TODOS_ALIADOS}
#TODO: PASSAR PENTE FINO NOS ELEMENTOS
#TODO: talvez passar esse enum pra um script de regras do sistema que definem varios enums
# e outras coisas
enum Elemento {FISICO, FOGO, GELO, ELETRICO, VENENO, CURA, MORTE}

@export var nome: String
@export var custo: int
@export var elemento: Elemento
@export var alvo: Alvo
@export var efeito: Vector2i # xdy | 1d4| 2d4
@export var atributo_chave: Personagem.Atributo

func tem_ap_suficiente(dono: PersonagemAbstrato) -> bool:
    return dono.ap >= custo

func determinar_bonus(dono: PersonagemAbstrato) -> int:
    assert(
        func():
            return Personagem.Atributo.values().find(atributo_chave) != -1,
        "ERRO: %a" % get_stack()
    )

    match(atributo_chave):
        Personagem.Atributo.FOR:
            return dono.estatisticas.forca / 10
        Personagem.Atributo.DES:
            return dono.estatisticas.destreza / 10
        Personagem.Atributo.INT:
            return dono.estatisticas.inteligencia / 10
        Personagem.Atributo.VON:
            return dono.estatisticas.vontade / 10
        _:
            return -1000

func aplicar_efeito(dono: PersonagemAbstrato, alvos: Array[PersonagemAbstrato]) -> void:
    # estou levando em consideracao que o efeito so vai ser no hp do personagem
    # ainda nao estou levando em consideracao habilidades com status effects e outros

    #TODO: PRINTAR MENSAGEM DE QUE NAO TEM AP SUFICIENTE NA UI
    if not tem_ap_suficiente(dono):
        print("%s não possui AP suficiente para usar %s." % [dono.nomeDisplay, nome])
        return

    var efeito_local: Vector3i
    efeito_local.x = efeito.x
    efeito_local.y = efeito.y
    efeito_local.z = determinar_bonus(dono)

    var rolagem_efeito: Dictionary = DiceRoller.roll(efeito_local)

    for esse_alvo in alvos:
        esse_alvo.sofrer_efeito_habilidade(self, rolagem_efeito["soma"])
