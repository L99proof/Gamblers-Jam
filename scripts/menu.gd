extends Node2D
const MUSIC_2 = preload("uid://nnfmrdo68lil")
const MUSIC_1 = preload("uid://byl63vn26r256")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Music.stream = MUSIC_2
	Music.pitch_scale = 1
	Music.volume_db = 0
	Music.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
 
func _on_button_pressed() -> void:
	Music.stream = MUSIC_1
	Music.pitch_scale = 1
	Music.volume_db = 14
	Music.play()
	get_tree().change_scene_to_file("res://scenes/world.tscn")


func _on_button_2_pressed():
	Music.stream = MUSIC_2
	Music.pitch_scale = 0.25
	Music.volume_db = 0
	Music.play()
	get_tree().change_scene_to_file("res://scenes/tutorial.tscn")

func _on_button_3_pressed():
	AudioServer.set_bus_mute(0, true)
