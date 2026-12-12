@tool
class_name AtorStats extends Resource

const DIVISOR_ATRIBUTO := 10 #divisor pelo qual sera calculado o bonus de atributo

enum Atributo {
	FOR = 0,
	DES = 1,
	INT = 2,
	VON = 3,
}

enum Tipo {
	HUMANOIDE = 0,
	MORTO_VIVO = 1,
}

const HP_BASE: int = 10
const AP_BASE: int = 5

@export var nome_display: String
@export var tipo: Tipo

@export_custom(
	PROPERTY_HINT_NONE,
	"",
	PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_READ_ONLY,
) var max_hp: int = -1

@export_custom(
	PROPERTY_HINT_NONE,
	"",
	PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_READ_ONLY,
) var max_ap: int #ability points

@export_custom(
	PROPERTY_HINT_NONE,
	"",
	PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_READ_ONLY,
) var iniciativa: int #valor adicionado a uma jogado de 1d10

#region ATRIBUTOS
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
#endregion

@export var afinidades_base: AfinidadesBase
@export var habilidades: Array[Habilidade]
@export var inventario: Array[ItemBase]


func _update_max_hp():
	@warning_ignore("integer_division")
	max_hp = forca / DIVISOR_ATRIBUTO + HP_BASE
	notify_property_list_changed()


func _update_max_ap():
	@warning_ignore("integer_division")
	max_ap = inteligencia / DIVISOR_ATRIBUTO + AP_BASE
	notify_property_list_changed()


func _update_iniciativa():
	@warning_ignore("integer_division")
	iniciativa = destreza / DIVISOR_ATRIBUTO
	notify_property_list_changed()


func print_info() -> void:
	for prop in self.get_property_list():
		if prop.usage & PROPERTY_USAGE_SCRIPT_VARIABLE:
			print(prop.name, ": ", self.get(prop.name))
