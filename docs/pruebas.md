# Pruebas

## v0.1

| Acción | Resultado esperado | Resultado real | Corrección |
|---|---|---|---|
| Ejecutar con F5 | Sale la cuenta atrás 3, 2, 1 y después "¡Ya!" | Correcto | - |
| No tocar nada durante la cuenta atrás | El coche no se mueve hasta el "¡Ya!" | Correcto | - |
| Salir: el coche cruza la meta nada más empezar | La carrera no termina | Correcto, sigue porque todavía no ha pasado por el checkpoint | - |
| Dar una vuelta completa sin chocar | El coche se para en la meta y sale el tiempo | Correcto, unos 7,6 s | - |
| Chocar de frente con un borde | Pierde velocidad y "Choques" sube a 1 | Correcto | - |
| Quedarse empujando contra el mismo muro | Debe contar un solo choque | Contaba un choque cada 0,5 s (7 choques en 3,5 s) | Quito el `crash_cooldown` y uso `touching_wall`: solo cuenta cuando empieza a tocar el muro. Repetida la prueba: 1 choque |
| Pulsar R al llegar a la meta | Vuelve a empezar con el tiempo a 0 y la cuenta atrás | Correcto | - |

## v0.2

### Turbo y récord

| Acción | Resultado esperado | Resultado real | Corrección |
|---|---|---|---|
| Pasar por la zona turbo de arriba | Acelera hasta 1,5 veces la velocidad (600) durante 1 s y el coche cambia de color | Correcto, llega a 600 y luego vuelve a 400 | - |
| Dar una vuelta cogiendo los dos turbos | Tarda menos que en la v0.1 | 6,88 s (en la v0.1 eran 7,63 s) | - |
| Terminar la primera vuelta | Sale "¡Nuevo récord!" y se ve "Récord: 6.88 s" | Correcto | - |
| Cerrar el juego y volver a abrirlo | Sigue saliendo el récord | Correcto, se lee de `user://best_time.txt` | - |
| Hacer una vuelta más lenta (7,43 s) | El récord no cambia | Correcto, sigue en 6,88 s | - |
| Pulsar R a mitad de carrera | Vuelve a la cuenta atrás con tiempo y choques a 0 y el récord se mantiene | Correcto | - |

### Repetir pruebas de la v0.1

| Acción | Resultado esperado | Resultado real |
|---|---|---|
| Salir y cruzar la meta | La carrera no termina | Correcto |
| Chocar de frente con un borde | 1 choque | Correcto |
| Quedarse empujando contra el muro | 1 choque | Correcto |

### Fallo encontrado: ir pegado al muro

| Acción | Resultado esperado | Resultado real | Corrección |
|---|---|---|---|
| Ir pegado al muro sin despegarse | El coche debería ir más lento mientras roza | Solo frenaba al principio; en 1 s volvía a 400 aunque siguiera tocando el muro | Mientras `touching_wall` es true, la velocidad máxima baja a la mitad. Repetida la prueba: se queda en 200 |

### Valores extremos en el Inspector

| Valor | Resultado | Decisión |
|---|---|---|
| `boost_multiplier` = 3 | Llega a casi 1200 de velocidad y se estrella 2 veces en las curvas | Demasiado |
| `boost_multiplier` = 2 | Llega a 800 y se estrella 1 vez en la curva de arriba a la izquierda | Demasiado |
| `boost_multiplier` = 1,5 | Llega a 600 y da la vuelta sin chocar | Lo dejo en 1,5 |

### Inspección mientras se juega

| Qué miro | Cómo | Valor |
|---|---|---|
| `speed` de Car al coger el turbo | Árbol Remoto → Car | Sube a 600 y baja a 400 cuando acaba el BoostTimer |
| `checkpoint_passed` al cruzar la meta en la salida | Punto de ruptura en el `if` de `_on_finish_body_entered` | `false`, por eso no termina la carrera |
| `best_time` después de la primera vuelta | Árbol Remoto → Main | 6.88 |

### Build

| Plataforma | Prueba | Resultado |
|---|---|---|
| Windows (escritorio) | Abrir la build fuera del editor y dar una vuelta con turbo |  |

## T3.1 · Capas y disparadores

| Acción | Resultado esperado | Resultado real |
|---|---|---|
| Pasar con el coche por la mancha de aceite | Entra `Car` y pierde la mitad de la velocidad | Correcto: en Output sale "Mancha de aceite: entra Car" y la velocidad baja de 400 a 200 |
| Dejar que la bola de prueba (capa 3) pase por la mancha | No pasa nada | Correcto: la bola pasa por encima muchas veces y en Output no sale nada |
| Poner también la capa 3 en la máscara de OilZone (prueba) | Ahora sí debería detectar la bola | Sale "entra TestBody" 8 veces en una vuelta. Lo vuelvo a dejar solo con la capa 2 |
| El coche pasa por encima de la bola | No chocan (la máscara del coche solo tiene muros) | Correcto, choques = 0 |
| Dar una vuelta entera con las nuevas capas | Turbos, checkpoint y meta siguen funcionando | Correcto: 2 turbos y vuelta completa en unos 7 s |

## Pendiente

- Medallas según el tiempo.
- Otro coche para elegir.
