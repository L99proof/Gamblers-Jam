extends Node2D
@onready var himothy: CharacterBody2D = $Himothy
const Knob = preload("uid://ewp006vln5h2")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_exit_1_body_entered(body: Node2D) -> void:
	if body == get_node("Himothy"):
		Globals.exit_num = 1
		get_tree().call_deferred("change_scene_to_file","res://scenes/knob.tscn")


func _on_exit_2_body_entered(body: Node2D) -> void:
	if body == get_node("Himothy"):
		Globals.exit_num = 2
		get_tree().call_deferred("change_scene_to_file","res://scenes/knob.tscn")


func _on_enter_1_body_entered(body: Node2D) -> void:
	if body == get_node("Himothy"):
		Globals.ent_num = 1
		get_tree().call_deferred("change_scene_to_file","res://scenes/knob.tscn")
