extends Node2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer
@onready var leave_timer: Timer = $leaveTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().scene_changed.connect(_exit_entered)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _exit_entered():
	timer.start()


func _on_timer_timeout() -> void:
	if Globals.exit_num == 1:
		animation_player.play("one to two")
		


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "one to two":
		leave_timer.start()


func _on_leave_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/world.tscn")
