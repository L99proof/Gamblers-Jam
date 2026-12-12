extends CharacterBody2D
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

const DASH_SPEED = 750.0 
const DASH_TIME = 0.15
const DASH_COOLDOWN = 0.35 

@export var dash_enabled: bool = true   

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_count = 0
var facing: float = 1.0
var dash_dir: float = 1.0
var dash_time_left: float = 0.0
var dash_cooldown_left: float = 0.0
var can_air_dash: bool = true


func _ready() -> void:
	_ensure_dash_action()



func _ensure_dash_action() -> void:
	if InputMap.has_action("dash"):
		InputMap.action_erase_events("dash")
	else:
		InputMap.add_action("dash")
	
	var e := InputEventKey.new()
	e.physical_keycode = KEY_SHIFT
	InputMap.action_add_event("dash", e)



func animate():
	if (velocity.x == 0 && velocity.y == 0):
		animated_sprite.play("idle")
	if (velocity.y < 0):
		animated_sprite.play("idle")
	if (velocity.y > 0):
		animated_sprite.play("idle")
	if ((velocity.x < 0 or velocity.x > 0) and (velocity.y ==0)):
		animated_sprite.play("orangeAnim")


func _physics_process(delta: float) -> void:
	dash_cooldown_left = maxf(0.0, dash_cooldown_left - delta)
	if is_on_floor():
		can_air_dash = true

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		facing = signf(direction)

	if dash_enabled and dash_time_left <= 0.0 and dash_cooldown_left <= 0.0 \
			and Input.is_action_just_pressed("dash") and (is_on_floor() or can_air_dash):
		if not is_on_floor():
			can_air_dash = false          # one dash per time in the air
		dash_time_left = DASH_TIME
		dash_cooldown_left = DASH_COOLDOWN
		dash_dir = signf(direction) if direction else facing

	if dash_time_left > 0.0:
		dash_time_left -= delta
		velocity = Vector2(dash_dir * DASH_SPEED, 0.0)
		move_and_slide()
		animate()
		return

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		audio_stream_player.play()
		jump_count = 1
	#handle double jump
	elif Input.is_action_just_pressed("ui_accept") and (not is_on_floor()) and Globals.can_jump == true and jump_count > 0:
		velocity.y = JUMP_VELOCITY
		audio_stream_player.play()
		jump_count -= 1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	animate()
