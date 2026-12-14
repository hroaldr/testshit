extends Node2D

const TILE_SIZE: int = 18

@export var world_size: Vector2i
@export var tick_time: float = 0.3
@export var bg_tile_texture: Texture2D
@export var player_texture: Texture2D
@export var pickup_texture: Texture2D
@export var follower_texture: Texture2D

var player: Sprite2D
var direction: Vector2i = Vector2i.ZERO
var pickup: Sprite2D
var followers: Array[Sprite2D] = []


func _ready() -> void:
	setup_background()
	setup_camera()
	setup_player()
	setup_timer()
	spawn_pickup()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("cam_right") and direction != Vector2i.LEFT:
		direction = Vector2i.RIGHT
	if Input.is_action_just_pressed("cam_left") and direction != Vector2i.RIGHT:
		direction = Vector2i.LEFT
	if Input.is_action_just_pressed("cam_up") and direction != Vector2i.DOWN:
		direction = Vector2i.UP
	if Input.is_action_just_pressed("cam_down") and direction != Vector2i.UP:
		direction = Vector2i.DOWN


func setup_background() -> void:
	for x: int in range(0, world_size.x):
		for y: int in range(0, world_size.y):
			var bg_tile := Sprite2D.new()
			bg_tile.texture = bg_tile_texture
			add_child(bg_tile)
			bg_tile.position = tile_addr_to_pos(Vector2(x, y))
			bg_tile.z_index = -1


func setup_camera() -> void:
	var camera := Camera2D.new()
	add_child(camera)
	camera.position = world_size * TILE_SIZE / 2.0
	camera.zoom = Vector2.ONE * 1.66


func setup_player() -> void:
	player = Sprite2D.new()
	player.texture = player_texture
	@warning_ignore("integer_division")
	player.position = tile_addr_to_pos(world_size / 2)
	add_child(player)


func setup_timer() -> void:
	var timer := Timer.new()
	timer.wait_time = tick_time
	timer.timeout.connect(tick)
	add_child(timer)
	timer.start()


func tile_addr_to_pos(addr: Vector2i) -> Vector2:
	return addr * TILE_SIZE


func pos_to_tile_addr(pos: Vector2) -> Vector2i:
	return pos / TILE_SIZE


func tick() -> void:
	var addr: Vector2i = pos_to_tile_addr(player.position)
	var old_addr: Vector2i = addr
	addr += direction
	
	if addr.x < 0 or addr.y < 0 or addr.x > world_size.x or addr.y > world_size.y:
		die()
	
	for follower in followers:
		var follower_addr: Vector2i = pos_to_tile_addr(follower.position)
		if addr == follower_addr:
			die()
	
	if followers.size() > 0:
		var follower_to_move: Sprite2D = followers.pop_front()
		follower_to_move.position = tile_addr_to_pos(old_addr)
		followers.append(follower_to_move)
	
	if addr == pos_to_tile_addr(pickup.position):
		pick()
	
	player.position = tile_addr_to_pos(addr)


func spawn_pickup() -> void:
	pickup = Sprite2D.new()
	pickup.texture = pickup_texture
	var spawn_pos: Vector2i = Vector2i(
		randi_range(1, world_size.x - 1),
		randi_range(1, world_size.y - 1))
	pickup.position = tile_addr_to_pos(spawn_pos)
	add_child(pickup)


func spawn_follower(addr: Vector2i) -> void:
	var follower := Sprite2D.new()
	follower.texture = follower_texture
	follower.position = tile_addr_to_pos(addr)
	add_child(follower)
	followers.append(follower)


func pick() -> void:
	spawn_follower(pos_to_tile_addr(pickup.position))
	pickup.queue_free()
	spawn_pickup()


func die() -> void:
	print("Oh non! Nous sommes foutus!")
	get_tree().reload_current_scene()
