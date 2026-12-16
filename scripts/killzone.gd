extends Area2D
const MUSIC_1 = preload("uid://byl63vn26r256")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Himothy":
		Music.stream = MUSIC_1
		Music.pitch_scale = 0.3
		Music.volume_db = 20
		Music.play()
		get_tree().call_deferred("change_scene_to_file", "res://scenes/death_screen.tscn")
