class_name UFO 
extends Area2D

signal ufo_crashed
signal ufo_picked_coin

@export var SPEED: float = 500.0

var dt: float


func _ready() -> void:
	area_entered.connect(_handle_collision)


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
	position += dir * SPEED * dt
	position = position.clamp(Vector2.ZERO, get_viewport_rect().size)


func _handle_collision(other: Area2D) -> void:
	if other is Obstacle:
		ufo_crashed.emit(other)
	
	if other is Coin:
		ufo_picked_coin.emit(other as Coin)
