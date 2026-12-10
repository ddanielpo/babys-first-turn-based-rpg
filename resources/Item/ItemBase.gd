@abstract class_name ItemBase extends Resource

enum Tipo {
    POCAO,
    PERGAMINHO,
    ARMA,
    ARMADURA,
    ACESSORIO,
    CHAVE,
    OUTRO,
}

@export var nome: String
@export var eh_stackavel: bool
#@export_custom(PROPERTY_HINT_TYPE_STRING, "= a 1 se eh_stackavel = false")
@export var stack_maxima: int
@export var tipo: Tipo #talvez adicionar um export de classe aqui
