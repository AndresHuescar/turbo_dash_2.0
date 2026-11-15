extends CharacterBody2D
# Script del coche: se mueve solo hacia delante y yo solo giro con las flechas.
# Tambien controla los choques y el turbo.

# Aviso a Main cuando choco para que sume un choque
signal crashed

# Valores que se pueden cambiar desde el Inspector
@export var max_speed: float = 400.0
@export var acceleration: float = 300.0
@export var turn_speed: float = 3.0 # en radianes por segundo
@export var boost_multiplier: float = 1.5 # probe con 2 y 3 y se estrellaba en las curvas
@export var boost_duration: float = 1.0

var speed: float = 0.0
var touching_wall: bool = false # para saber si en el frame anterior ya estaba tocando
var boosting: bool = false


func _physics_process(delta: float) -> void:
	# get_axis da -1 si pulso izquierda, 1 si pulso derecha y 0 si nada
	var turn := Input.get_axis("move_left", "move_right")
	rotation += turn * turn_speed * delta

	# El coche acelera solo, el jugador solo gira
	if boosting:
		# con lerp se acerca un 10% cada frame a la velocidad del turbo, asi no pega el salto de golpe
		speed = lerpf(speed, max_speed * boost_multiplier, 0.1)
	elif touching_wall:
		# Rozando el muro no puede ir a tope (antes se podia ir pegado al muro sin frenar)
		speed = move_toward(speed, max_speed * 0.5, acceleration * delta)
	else:
		speed = move_toward(speed, max_speed, acceleration * delta)

	# Vector2.RIGHT es (1, 0), al girarlo con la rotacion del coche me da hacia donde mira el morro
	velocity = Vector2.RIGHT.rotated(rotation) * speed
	move_and_slide()

	# Solo cuenta como choque cuando empieza a tocar el muro
	# (en la v0.1 contaba un choque cada medio segundo si te quedabas pegado)
	var hit := get_slide_collision_count() > 0
	if hit and not touching_wall:
		speed = speed * 0.4 # al chocar se queda con el 40% de la velocidad
		crashed.emit()
	touching_wall = hit


# La llama Main cuando paso por una zona turbo
func start_boost() -> void:
	boosting = true
	$Sprite2D.modulate = Color(1, 0.8, 0.3) # lo pongo mas amarillo para que se note el turbo
	$BoostTimer.start(boost_duration)


# Cuando se acaba el BoostTimer vuelve todo a lo normal
func _on_boost_timer_timeout() -> void:
	boosting = false
	$Sprite2D.modulate = Color.WHITE
