extends CharacterBody2D
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_count = 0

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
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	animate()
