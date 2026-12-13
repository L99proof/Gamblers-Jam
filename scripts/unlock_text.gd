extends AnimationPlayer
@onready var unlock_text: Label = $"../Himothy/unlock text"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globals.can_jump == true and Globals.can_runj == true:
		unlock_text.text = "You unlocked the double jump"
		self.play("jump appear")
		Globals.can_runj = false
	if Globals.dash_enabled == true and Globals.can_rund == true:
		unlock_text.text = "You unlocked the dash"
		self.play("jump appear")
		Globals.can_rund = false


func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name != "go back":
		self.play("go back")
