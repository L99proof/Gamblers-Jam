extends Area2D

@export var loop_height: float = 600.0
@export var max_fall_speed: float = 1200.0

func _on_body_entered(body: Node2D) -> void:
	if body.name != "Himothy":
		return
	if body is CharacterBody2D:
		if body.velocity.y <= 0.0:
			return
		body.velocity.y = min(body.velocity.y, max_fall_speed)
	var target_pos := Vector2(body.global_position.x, body.global_position.y - loop_height)
	body.set_deferred("global_position", target_pos)
