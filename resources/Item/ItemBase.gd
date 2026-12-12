@abstract class_name ItemBase extends Resource

enum Tipo {
    POCAO = 0,
    PERGAMINHO = 1,
    ARMA = 2,
    ARMADURA = 3,
    ACESSORIO = 4,
    CHAVE = 5,
    OUTRO = 6,
}

@export var nome: String
@export var eh_stackavel: bool
#@export_custom(PROPERTY_HINT_TYPE_STRING, "= a 1 se eh_stackavel = false")
@export var stack_maxima: int
@export var tipo: Tipo #	talvez adicionar um export de classe aqui
