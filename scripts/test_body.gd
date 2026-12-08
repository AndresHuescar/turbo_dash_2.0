extends CharacterBody2D
# Cuerpo de prueba para comprobar las capas y mascaras.
# Esta en la capa 3 "pruebas" y va de un lado a otro de la recta pasando por
# encima de la mancha de aceite. La mancha solo mira la capa 2 "coche",
# asi que esta bola no tiene que activarla.

@export var speed: float = 150.0

var direction: float = 1.0


func _physics_process(delta: float) -> void:
	# Solo choca con los muros (mascara 1), y cuando choca se da la vuelta
	var collision := move_and_collide(Vector2(direction * speed * delta, 0))
	if collision:
		direction = -direction
