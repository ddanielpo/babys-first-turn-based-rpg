class_name DiceRoller extends RefCounted

static func roll(rolagem: Vector3i) -> Dictionary[String, Variant]:
    #exemplo: 1d4 + 1 = Vector3i(1, 4, 1)
    
    var resultados: Array[int]
    var soma: int = rolagem[2]

    for _dado in range(rolagem[0]):
        var resultado_temp: int = randi_range(1, rolagem[1])
        resultados.append(resultado_temp)
        soma += resultado_temp

    return {
        "resultados": resultados,
        "soma": soma,
    }

    
static func vector2_to_dice_notation(vec2: Vector2i):
    return "%dd%d" % [vec2[0], vec2[1]]