class_name EstatisticasPersonagem extends Resource

@export var nomeDisplay: String
@export_custom(PROPERTY_HINT_NONE, "", PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_READ_ONLY)
var max_hp: int
@export_custom(PROPERTY_HINT_NONE, "", PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_READ_ONLY)
var max_ap: int #ability points
@export var atributos: Dictionary[String, int] = {
    "Força": -1,
    "Destreza": -1,
    "Inteligência": -1,
    "Vontade": -1,
}
@export var habilidades: Array[Habilidade]
@export var inventario: Array[Item]
