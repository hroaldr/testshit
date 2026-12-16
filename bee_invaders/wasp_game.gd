extends Node2D

signal lives_updated(lives: int)
signal score_updated(score: int)

@export var wasp_scene: PackedScene
@export var projectile_scene: PackedScene
@export var lives: int = 3

@onready var player: Player = $Player
@onready var lives_display: LivesDisplay = %LivesDisplay
@onready var score_display: ScoreDisplay = %ScoreDisplay

var score: int = 0


func _ready() -> void:
	player.projectile_fired.connect(_on_projectile_fired)
	
	lives_updated.connect(lives_display.update)
	score_updated.connect(score_display.update)
	lives_updated.emit(lives)
	score_updated.emit(score)
	
	spawn_wave()


func spawn_wave() -> void:
	for i: int in range(5):
		var new_wasp: Wasp = wasp_scene.instantiate() as Wasp
		add_child(new_wasp)
		var x_inc: float = get_viewport_rect().size.x / 5
		new_wasp.position = Vector2(x_inc * (i + 0.5), 64)
		new_wasp.projectile_fired.connect(_on_projectile_fired)


func _on_projectile_fired(pos: Vector2, dir: Vector2) -> void:
	var projectile: Projectile = projectile_scene.instantiate() as Projectile
	add_child(projectile)
	projectile.position = pos
	projectile.velocity = dir
	projectile.area_entered.connect(_on_projectile_collision.bind(projectile))


func _on_projectile_collision(other: Area2D, projectile: Projectile) -> void:
	if other is Player:
		lives -= 1
		lives_updated.emit(lives)
		if lives == 0:
			get_tree().reload_current_scene.call_deferred()
		projectile.queue_free()
	
	if other is Wasp:
		other.queue_free()
		score += 100
		score_updated.emit(score)
		projectile.queue_free()
