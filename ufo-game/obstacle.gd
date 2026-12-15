class_name Obstacle extends Area2D

@export var velocity: Vector2

func _ready() -> void:
	input_event.connect(handle_input_event)


func _process(delta: float) -> void:
	position += velocity * delta


func handle_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton\
			and event.button_index == MOUSE_BUTTON_LEFT\
			and event.pressed:
		queue_free()
