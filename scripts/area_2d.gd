extends Area2D
@onready var movingwall_4: AnimatableBody2D = $"../movingStuff/movingwall4"
@onready var animation_player: AnimationPlayer = $"../movingStuff/movingwall4/AnimationPlayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Himothy":
		print("gisldkfjhs")
		movingwall_4.position.x = 3280.0
		movingwall_4.position.y = -1290.0
		animation_player.play("movin4")
