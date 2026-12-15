class_name SpecialObstacle extends Obstacle

@export var spin_speed: float = 1.0


func _process(delta: float) -> void:
	rotation += spin_speed * delta
