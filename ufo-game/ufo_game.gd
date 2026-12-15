extends Node2D

signal score_updated(score: int)

@export var obstacle_scene: PackedScene

@onready var ufo: UFO = %ufo
@onready var coin: Coin = $Coin
@onready var score_label: ScoreBox = %Score
@onready var restart_button: Button = %restart_button

var current_score: int
var dt: float


func _ready() -> void:
	ufo.ufo_crashed.connect(handle_collision)
	ufo.ufo_picked_coin.connect(_handle_pickup_coin)
	
	var new_obstacle: Obstacle = obstacle_scene.instantiate() as Obstacle
	add_child(new_obstacle)
	new_obstacle.position = Vector2(50, 50)
	new_obstacle.velocity = Vector2(50, 50)
	
	score_updated.connect(score_label.update_text)
	score_updated.emit(0)
	
	restart_button.pressed.connect(_handle_request_restart)


func handle_collision(_other: Area2D) -> void:
	get_tree().reload_current_scene.call_deferred()


func _handle_pickup_coin(ccoin: Coin) -> void:
	print("I'm adding " + str(ccoin.value))
	ccoin.queue_free()
	current_score += ccoin.value
	score_updated.emit(current_score)


func _handle_request_restart() -> void:
	get_tree().reload_current_scene.call_deferred()
