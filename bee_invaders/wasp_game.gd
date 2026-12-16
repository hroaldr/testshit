extends Node2D

signal lives_updated
signal score_updated

@export var projectile_scene: PackedScene
@export var live: int = 3

@onready var player: Player = $Player
@onready var wasp: Wasp = $KillerWasp
@onready var lives_display: LivesDisplay = %LivesDisplay
@onready var score_display: LivesDisplay = %ScoreDisplay


func _ready() -> void:
	player.projectile_fired.connect(_on_projectile_fired)
	wasp.projectile_fired.connect(_on_projectile_fired)
	lives_updated.connect(lives_display.update)
	score_updated.connect(score_display.update)


func _on_projectile_fired(pos: Vector2, dir: Vector2) -> void:
	var projectile: Projectile = projectile_scene.instantiate() as Projectile
	add_child(projectile)
	projectile.position = pos
	projectile.velocity = dir
	projectile.area_entered.connect(_on_projectile_collision.bind(projectile))


func _on_projectile_collision(other: Area2D, projectile: Projectile) -> void:
	if other is not Projectile:
		other.queue_free()
		projectile.queue_free()
