# Todo Babys First Turn Based RPG

4\. Habilidade and AtorAbstrato know each other (do it later). Habilidade.aplicar\_efeito calls the actor, which calls back into aplicar\_efeito\_habilidade. Whether a skill heals is also decided in the actor via elemento == VIDA. Your own comment says status effects are coming. The component version is a skill holding a list of effects:

```gdscript

@export var efeitos: Array[Efeito]  # EfeitoDano, EfeitoCura, EfeitoStatus...
```

Efeito would be a small Resource with one aplicar(...) method and a few leaf subclasses. That's one level of inheritance, which is fine, because composition and shallow inheritance work together in Godot. Wait for the first skill that needs two kinds of effect, and the VIDA hack disappears then.

### Pesquisar na conversa com claude:

Action objects, explained from scratch

