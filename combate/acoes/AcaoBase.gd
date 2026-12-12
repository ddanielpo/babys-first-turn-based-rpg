@abstract class_name AcaoBase extends RefCounted

var dono: AtorBase


func _init(dono_init) -> void:
	dono = dono_init


@abstract func pode_executar() -> bool


@abstract func executar() -> void
