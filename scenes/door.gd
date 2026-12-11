extends Area2D

@onready var label: Label = $Label
var door_num: int = 1

func _ready() -> void:
	if name.begins_with("door"):
		var num_str: String = name.trim_prefix("door")
		door_num = 1 if num_str.is_empty() else int(num_str)
		label.text = "#" + str(door_num)

	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Himothy":
		Globals.exit_num = door_num
		get_tree().call_deferred("change_scene_to_file", "res://scenes/knob.tscn")
