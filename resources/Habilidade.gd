class_name Habilidade extends Resource

enum Alvo {SI, UM_INIMIGO, TODOS_INIMIGOS, UM_ALIADO, TODOS_ALIADOS}
enum Elemento {FISICO, FOGO, GELO, ELETRICO, VENENO, CURA, MORTE}

@export var nome: String
@export var custo: int
@export var elemento: Elemento
@export var alvo: Alvo
@export var efeito: Vector3 # xdy + bonus | 1d4 + 2 | 2d4 + 0, etc
