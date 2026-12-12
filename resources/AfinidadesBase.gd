class_name AfinidadesBase extends Resource

enum Reacao {
	NEUTRA,
	RESISTENTE,
	VULNERAVEL,
	INVULNERAVEL,
}

@export var vulnerabilidades: Array[RegrasSistema.Elemento]
@export var resistencias: Array[RegrasSistema.Elemento]
@export var invulnerabilidades: Array[RegrasSistema.Elemento]
