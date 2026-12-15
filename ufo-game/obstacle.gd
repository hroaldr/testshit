extends Area2D


func _ready() -> void:
	input_event.connect(handle_input_event)


func handle_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton\
			and event.button_index == MOUSE_BUTTON_LEFT\
			and event.pressed:
		queue_free()
