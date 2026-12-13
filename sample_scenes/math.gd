extends Node2D

const CHARACTER_SPEED: int = 500
@export var SPEED: int = 200

var cam: Camera2D

var sprite: Sprite2D
var texture: Texture2D = preload("res://assets/Tiles/Characters/tile_0000.png")

var dt: float


func _ready() -> void:
	sprite = Sprite2D.new()
	sprite.texture = texture
	sprite.position = Vector2.ZERO + sprite.texture.get_size()
	add_child(sprite)
	cam = Camera2D.new()
	add_child(cam)


func _process(delta: float) -> void:
	dt = delta
	#sprite.position += Vector2.RIGHT * delta * CHARACTER_SPEED
	sprite.position = Vector2(clampf(sprite.position.x + CHARACTER_SPEED * delta, 0, 1000), sprite.position.y)
	if Input.is_action_pressed("action_button"):
		print("I lick sperm!")
	
	if Input.is_action_pressed("cam_down"):
		move(Vector2.DOWN)
	if Input.is_action_pressed("cam_right"):
		move(Vector2.RIGHT)
	if Input.is_action_pressed("cam_left"):
		move(Vector2.LEFT)
	if Input.is_action_pressed("cam_up"):
		move(Vector2.UP)
	
	if Input.is_action_just_pressed("timer_stop"):
		run_timer()


func round_vector(inp: Vector2) -> Vector2i:
	return Vector2i(ceili(inp.x), ceili(inp.y))


func move(direction: Vector2) -> void:
	cam.position += direction * SPEED * dt


func handle_timeout():
	print("Time out!")


func run_timer() -> void:
	var timer := Timer.new()
	add_child(timer)
	timer.wait_time = 5.0
	var lambda: Callable = func() -> void:
		print("Time's out. Prepare Uranus!")
		timer.queue_free()
	timer.timeout.connect(lambda)
	timer.one_shot = true
	timer.start()
