extends Node2D
# Script principal de la carrera. Lleva la cuenta atras, el tiempo, los choques,
# el checkpoint, la meta, los turbos y el record.

# Archivo donde guardo el mejor tiempo (user:// es la carpeta de datos del juego)
const SAVE_PATH := "user://best_time.txt"

var race_time: float = 0.0
var racing: bool = false
var checkpoint_passed: bool = false
var crashes: int = 0
var best_time: float = 0.0 # 0 significa que todavia no hay record


func _ready() -> void:
	# El coche no se puede mover hasta que acabe la cuenta atras
	$Car.set_physics_process(false)
	load_best_time()
	update_crashes()
	update_record()
	$StartTimer.start()


func _process(delta: float) -> void:
	if racing:
		race_time += delta
		# quito el "¡Ya!" cuando ha pasado 1 segundo
		if race_time > 1.0:
			$StatusLabel.text = ""
	elif not $StartTimer.is_stopped():
		# Cuenta atrás: 3, 2, 1 (ceili redondea hacia arriba)
		$StatusLabel.text = str(ceili($StartTimer.time_left))

	$TimeLabel.text = "Tiempo: %.2f s" % race_time

	# Con R se recarga la escena y empieza todo de nuevo
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()


func update_crashes() -> void:
	$CrashLabel.text = "Choques: " + str(crashes)


func update_record() -> void:
	if best_time > 0.0:
		$RecordLabel.text = "Récord: %.2f s" % best_time
	else:
		$RecordLabel.text = "Récord: -"


# Lee el record del archivo si existe (la primera vez no existe)
func load_best_time() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
		best_time = file.get_as_text().to_float()


func save_best_time() -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(str(best_time))


# Señal timeout del StartTimer: aqui empieza la carrera de verdad
func _on_start_timer_timeout() -> void:
	racing = true
	$Car.set_physics_process(true)
	$StatusLabel.text = "¡Ya!"


func _on_checkpoint_body_entered(body: Node2D) -> void:
	if body == $Car:
		checkpoint_passed = true


# Las dos zonas turbo estan conectadas a esta misma funcion
func _on_boost_zone_body_entered(body: Node2D) -> void:
	if body == $Car and racing:
		$Car.start_boost()


# Mancha de aceite (zona de peligro). Su mascara solo tiene la capa 2 "coche",
# por eso la bola de prueba (capa 3) pasa por encima y no la activa.
func _on_oil_body_entered(body: Node2D) -> void:
	print("Mancha de aceite: entra ", body.name)
	if body == $Car and racing:
		$Car.speed = $Car.speed * 0.5 # pierde la mitad de la velocidad


func _on_finish_body_entered(body: Node2D) -> void:
	# Al salir también se cruza la meta, por eso hace falta el checkpoint
	if body == $Car and racing and checkpoint_passed:
		racing = false
		$Car.set_physics_process(false)
		var message := "¡Meta! %.2f s" % race_time
		# Si no habia record o he mejorado el tiempo, lo guardo
		if best_time == 0.0 or race_time < best_time:
			best_time = race_time
			save_best_time()
			update_record()
			message += "\n¡Nuevo récord!"
		$StatusLabel.text = message + "\nPulsa R para repetir"


# Señal crashed que viene del coche
func _on_car_crashed() -> void:
	crashes += 1
	update_crashes()
