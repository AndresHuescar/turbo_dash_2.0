# Turbo Dash

Juego de carreras contrarreloj en 2D visto desde arriba. El coche avanza solo y el jugador solo tiene que girar para dar la vuelta al circuito en el menor tiempo posible.

## Bucle principal

1. Cuenta atrás de 3 segundos.
2. Empieza la carrera y se pone en marcha el cronómetro.
3. Se conduce por el circuito. Si el coche choca con un borde, pierde velocidad.
4. Al llegar a la meta, después de pasar por el checkpoint, el coche se para y sale el tiempo.
5. Con R se vuelve a empezar para intentar mejorar el tiempo.

## Versiones

### T3.1 · Capas y disparadores

- Nueva mancha de aceite en la recta de la derecha: si el coche pasa por encima pierde la mitad de la velocidad.
- Las capas de física tienen nombre y todas las zonas detectan solo al coche.
- Bola azul de prueba (capa "pruebas") para comprobar que las zonas no la detectan.
- Explicado en `docs/fisicas.md`.

### v0.2

- Zonas turbo (naranjas) en las dos rectas largas: durante 1 s el coche va 1,5 veces más rápido.
- Récord: se guarda el mejor tiempo y se ve en pantalla. Se mantiene al cerrar el juego.
- Si el coche va rozando el muro, va más lento.

### v0.1

- Primera versión jugable con el bucle principal.

## Cómo abrirlo

1. Abrir Godot 4.7.
2. En el gestor de proyectos, pulsar Importar y elegir `project.godot`.
3. Pulsar F5. La escena principal es `scenes/main.tscn`.

## Controles

| Tecla | Acción |
|---|---|
| ← / A | Girar a la izquierda |
| → / D | Girar a la derecha |
| R | Reiniciar la carrera |

## Mecánica principal

| Pregunta | En Turbo Dash |
|---|---|
| ¿Qué hace el jugador? | Gira el coche, que avanza solo |
| ¿Qué se comprueba? | Si choca con un borde, si pasa por un turbo y si llega a la meta después del checkpoint |
| ¿Qué dato cambia? | La velocidad, los choques, el tiempo y el récord |
| ¿Qué respuesta recibe? | El coche frena al chocar, acelera en el turbo y al final ve su tiempo y si ha hecho récord |

## Escenas y scripts

- `scenes/car.tscn` + `scripts/car.gd`: movimiento del coche y turbo. Emite la señal `crashed` cuando choca.
- `scenes/main.tscn` + `scripts/main.gd`: coordina la carrera (cuenta atrás, tiempo, checkpoint, turbos, meta, récord y reinicio).
- `StartTimer` (Timer de 3 s) controla la cuenta atrás.
- `BoostTimer` (Timer dentro de Car) controla cuánto dura el turbo.
- `Finish`, `Checkpoint`, `BoostZone1` y `BoostZone2` son Area2D y avisan con `body_entered`.
- El récord se guarda en `user://best_time.txt`.
- `OilZone` (Area2D) es la mancha de aceite y avisa a Main con `body_entered`.
- `TestBody` + `scripts/test_body.gd`: cuerpo de prueba que va de un lado a otro por encima de la mancha.
