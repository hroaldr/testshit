class_name Player 
extends Area2D

signal projectile_fired(pos: Vector2, dir: Vector2)

@export var SPEED: float = 300.0
@export var projectile_speed = 200.0


var dt: float


func _process(delta: float) -> void:
	dt = delta
	
	if Input.is_action_pressed("cam_left"):
		move(Vector2.LEFT)
	elif Input.is_action_pressed("cam_right"):
		move(Vector2.RIGHT)
	
	if Input.is_action_just_pressed("fire"):
		projectile_fired.emit(position + Vector2.UP * 128, Vector2.UP * projectile_speed)
	
	position = position.clamp(Vector2.ZERO, get_viewport_rect().size)


func move(dir: Vector2) -> void:
	position += dir * SPEED * dt
