class_name Projectile extends Area2D

var velocity: Vector2


func _process(delta: float) -> void:
	position += delta * velocity
