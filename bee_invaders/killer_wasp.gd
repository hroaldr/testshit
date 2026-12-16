class_name Wasp extends Area2D

signal projectile_fired(pos: Vector2, dir: Vector2)

@export var projectile_speed: float = 200.0
@export var fire_rate: float = 2.0
@export var move_speed: float = 20.0

var fire_timer: Timer
var anchored_x: float


func _ready() -> void:
	fire_timer = Timer.new()
	fire_timer.wait_time = fire_rate
	fire_timer.timeout.connect(_on_fire_timer_timeout)
	add_child(fire_timer)
	
	anchored_x = position.x
	
	fire_timer.start()


func _process(delta: float) -> void:
	position = Vector2(position.x + sin(Time.get_ticks_msec()),
						position.y + move_speed * delta)
	


func _on_fire_timer_timeout() -> void:
	projectile_fired.emit(position + Vector2.DOWN * 100, Vector2.DOWN * projectile_speed)
