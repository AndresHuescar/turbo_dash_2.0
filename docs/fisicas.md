# T3.1 · Capas, máscaras y disparadores

## Qué he añadido

Una **mancha de aceite** en la recta de la derecha. Es una zona de peligro: si el coche pasa por encima, pierde la mitad de la velocidad. Hay que esquivarla girando.

- Nodo: `OilZone` (Area2D) en `scenes/main.tscn`, en la posición (1130, 360).
- Forma: `CollisionShape2D` con un `RectangleShape2D` de 100 × 80.
- Dibujo: un `ColorRect` oscuro del mismo tamaño.
- Señal: `body_entered` conectada a `_on_oil_body_entered()` en `main.gd`.

```gdscript
func _on_oil_body_entered(body: Node2D) -> void:
	print("Mancha de aceite: entra ", body.name)
	if body == $Car and racing:
		$Car.speed = $Car.speed * 0.5
```

## Capas de física

He puesto nombre a las capas en Proyecto → Configuración del proyecto → Nombres de capas → Física 2D:

| Capa | Nombre | Quién está |
|---|---|---|
| 1 | muros | `Track` (los bordes del circuito) |
| 2 | coche | `Car` |
| 3 | pruebas | `TestBody` (la bola azul de prueba) |

## Capa y máscara de cada cuerpo o zona

| Nodo | Tipo | Capa (dónde está) | Máscara (qué detecta) |
|---|---|---|---|
| Track | StaticBody2D | 1 muros | - |
| Car | CharacterBody2D | 2 coche | 1 muros |
| TestBody | CharacterBody2D | 3 pruebas | 1 muros |
| OilZone | Area2D | ninguna | 2 coche |
| Finish, Checkpoint | Area2D | ninguna | 2 coche |
| BoostZone1, BoostZone2 | Area2D | ninguna | 2 coche |

- Las zonas no están en ninguna capa porque nadie tiene que detectarlas a ellas. Lo que importa es su **máscara**: solo miran la capa 2, así que solo reaccionan al coche.
- El coche solo tiene en la máscara los muros, por eso choca con los bordes pero atraviesa la bola de prueba.
- Antes todo estaba en la capa 1 y el código comprobaba `body == $Car`. Lo dejo igual por seguridad, pero ahora el filtro lo hace la máscara.

## Cuerpo de prueba

`TestBody` es una bola azul en la capa 3. Va de un lado a otro de la recta pasando por encima de la mancha (`scripts/test_body.gd`): usa `move_and_collide()` y, cuando toca un muro, cambia de dirección. Sirve para comprobar que la mancha solo detecta el cuerpo que quiero.
