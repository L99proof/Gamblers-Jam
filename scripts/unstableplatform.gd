extends AnimatableBody2D
@onready var timer: Timer = $Timer
@onready var area_2d: Area2D = $Area2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var fall = false
var i = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _physics_process(delta: float) -> void:
	if fall == true:
		position.y += i
		i += 1
	if i == 2:
		timer.start(3)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Himothy":
		print("ow")
		animation_player.play("shake")
		timer.start(1)
		area_2d.queue_free()


func _on_timer_timeout() -> void:
	if fall == true:
		queue_free()
	animation_player.stop()
	fall = true
