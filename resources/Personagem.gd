@tool
class_name Personagem extends Resource
#TODO: RENOMEAR PRA PERSONAGEMESTATS

#TODO: talvez passar esse enum pra um script de regras do sistema que definem varios enums
# e outras coisas
enum Atributo{FOR, DES, INT, VON}

const HP_BASE: int = 10
const AP_BASE: int = 5

@export var nomeDisplay: String
@export var ehAliado: bool

@export_custom(PROPERTY_HINT_NONE, "", PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_READ_ONLY)
var max_hp: int = -1

@export_custom(PROPERTY_HINT_NONE, "", PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_READ_ONLY)
var max_ap: int #ability points

@export_custom(PROPERTY_HINT_NONE, "", PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_READ_ONLY)
var iniciativa: int #valor adicionado a uma jogado de 1d10

@export var forca: int:
    set(value):
        forca = value
        _update_max_hp()

@export var destreza: int:
    set(value):
        destreza = value
        _update_iniciativa()

@export var inteligencia: int:
    set(value):
        inteligencia = value
        _update_max_ap()

@export var vontade: int

@export var fraquezas: Array[Habilidade.Elemento]
@export var invulnerabilidades: Array[Habilidade.Elemento]

@export var habilidades: Array[Habilidade]
@export var inventario: Array[Item]


func _update_max_hp():
    @warning_ignore("integer_division")
    max_hp = forca / 10 + HP_BASE
    notify_property_list_changed()

func _update_max_ap():
    @warning_ignore("integer_division")
    max_ap = inteligencia / 10 + AP_BASE
    notify_property_list_changed()

func _update_iniciativa():
    @warning_ignore("integer_division")
    iniciativa = destreza / 10
    notify_property_list_changed()
