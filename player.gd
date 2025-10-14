extends CharacterBody2D

# --- Variables de Movimiento ---
const WALK_SPEED = 300.0 # Renombramos SPEED a WALK_SPEED para claridad
const RUN_SPEED = 500.0  # --- NUEVO: Velocidad al correr ---
const JUMP_VELOCITY = -400.0
const MAX_JUMPS = 2
const ATTACK_DURATION = 0.3

# --- Variable de Gravedad ---
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# --- Variables de Estado del Jugador ---
var jumps_done = 0
var is_attacking = false
var attack_timer = 0.0

# --- Referencia al Nodo del Sprite ---
@onready var sprite = $Sprite2D


func _physics_process(delta):
	# --- GRAVEDAD ---
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		jumps_done = 0

	# --- SALTO ---
	if Input.is_action_just_pressed("ui_accept"):
		if is_on_floor() or (jumps_done < MAX_JUMPS and MAX_JUMPS > 1):
			velocity.y = JUMP_VELOCITY
			jumps_done += 1

	# --- MOVIMIENTO HORIZONTAL ---
	var direction = Input.get_axis("ui_left", "ui_right")
	
	if direction:
		# --- LÓGICA DE CORRER ACTUALIZADA ---
		if Input.is_action_pressed("run"):
			# Usa la velocidad de correr si la tecla "run" está presionada
			velocity.x = direction * RUN_SPEED
		else:
			# Usa la velocidad normal de caminar
			velocity.x = direction * WALK_SPEED
		
		sprite.flip_h = direction < 0
	else:
		# Desacelera usando la velocidad base
		velocity.x = move_toward(velocity.x, 0, WALK_SPEED)

	# --- ATAQUE ---
	if Input.is_action_just_pressed("attack") and not is_attacking:
		start_attack()
	
	if is_attacking:
		attack_timer -= delta
		if attack_timer <= 0:
			end_attack()

	# --- APLICAR MOVIMIENTO ---
	move_and_slide()


# --- FUNCIONES DE ATAQUE ---
func start_attack():
	is_attacking = true
	attack_timer = ATTACK_DURATION
	print("¡Ataque iniciado!")
	
	# --- NUEVO: Tiñe el sprite de un color rojizo ---
	sprite.modulate = Color(1, 0.5, 0.5)

func end_attack():
	is_attacking = false
	print("Ataque terminado.")
	
	# --- NUEVO: Devuelve el sprite a su color normal ---
	sprite.modulate = Color(1, 1, 1)
