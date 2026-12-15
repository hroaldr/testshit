extends Node2D

@export var SPEED: float = 500.0

@onready var ufo: Area2D = %ufo

var dt: float


func _ready() -> void:
	ufo.area_entered.connect(handle_collision)


func _process(delta: float) -> void:
	dt = delta
	if Input.is_action_pressed("cam_up"):
		move(Vector2.UP)
	if Input.is_action_pressed("cam_down"):
		move(Vector2.DOWN)
	if Input.is_action_pressed("cam_left"):
		move(Vector2.LEFT)
	if Input.is_action_pressed("cam_right"):
		move(Vector2.RIGHT)


func move(dir: Vector2) -> void:
	ufo.position += dir * SPEED * dt
	ufo.position = ufo.position.clamp(Vector2.ZERO, get_viewport_rect().size)


func handle_collision(other: Area2D) -> void:
	get_tree().reload_current_scene.call_deferred()
