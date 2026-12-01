extends CharacterBody2D

@export var velocidad_maxima: float = 350.0
@export var aceleracion: float = 1800.0
@export var frenado: float = 1100.0
@export var gravedad: float = 2000.0
@export var velocidad_salto: float = 550.0
# @export var doble_salto: int = 2

@onready var salida: Vector2 = position

func _physics_process(delta: float) -> void:
	var direccion := Input.get_axis("left", "right")
	var cambio := aceleracion if direccion != 0.0 else frenado
	velocity.x = move_toward(velocity.x, direccion * velocidad_maxima, cambio * delta)

	if not is_on_floor():
		velocity.y += gravedad * delta
	elif Input.is_action_just_pressed("ui_accept"):
		velocity.y = -velocidad_salto
		# doble_salto -= 1
		

	move_and_slide()

	if position.y > 490.0:
		position = salida
		velocity = Vector2.ZERO
