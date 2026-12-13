extends Node2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer
@onready var leave_timer: Timer = $leaveTimer
@onready var knobles: Sprite2D = $AnimationPlayer/knobles

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().scene_changed.connect(_exit_entered)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _exit_entered():
	if Globals.exit_num == 2:
		knobles.rotation_degrees = 5.6
	if Globals.exit_num == 3:
		knobles.rotation_degrees = 34.0
	if Globals.exit_num == 4:
		knobles.rotation_degrees = 62.4
	if Globals.exit_num == 5:
		knobles.rotation_degrees = 81.3
	if Globals.exit_num == 6:
		knobles.rotation_degrees = 119.2
	if Globals.exit_num == 7:
		knobles.rotation_degrees = 157.1
	if Globals.exit_num == 8:
		knobles.rotation_degrees = 185.5
	if Globals.exit_num == 9:
		knobles.rotation_degrees = 218.0
	if Globals.exit_num == 10:
		knobles.rotation_degrees = 254.0
	timer.start()

#sets animation based one door num after 1 sec
func _on_timer_timeout() -> void:
	if Globals.exit_num == 1:
		animation_player.play("one to two")
		Globals.spawnx = 1228
		Globals.spawny = 2031
	if Globals.exit_num == 2:
		animation_player.play("two to three")
		Globals.spawnx = 1709
		Globals.spawny = 904
	if Globals.exit_num == 3:
		animation_player.play("three to four")
		Globals.spawnx = 1615
		Globals.spawny = 90
	if Globals.exit_num == 4:
		animation_player.play("four to five")
		Globals.spawnx = 2200
		Globals.spawny = -1382
	if Globals.exit_num == 5:
		animation_player.play("five to six")
		Globals.spawnx = -1641.0
		Globals.spawny = -1856.0
	if Globals.exit_num == 6:
		animation_player.play("six to seven")
		Globals.spawnx = -3354.0
		Globals.spawny = 414.0
	if Globals.exit_num == 7:
		animation_player.play("seven to eight")
		Globals.spawnx = -3704.0
		Globals.spawny = 1663.0
	if Globals.exit_num == 8:
		animation_player.play("eight to nine")
		Globals.spawnx = -3639.0
		Globals.spawny = 4416.0
	if Globals.exit_num == 9:
		animation_player.play("nine to ten")
		Globals.spawnx = 1576.0
		Globals.spawny = -3184.0
	if Globals.exit_num == 10:
		Globals.spawnx = 4296.0
		Globals.spawny = 1743.0
		
		animation_player.play("eleven appear")
	Globals.exit_num = 0


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name != "RESET" and anim_name != "eleven appear":
		leave_timer.start()
	if anim_name == "eleven appear":
		animation_player.play("ten to ELEVEN")


func _on_leave_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/world.tscn")
