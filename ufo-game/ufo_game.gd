extends Node2D

@onready var ufo: UFO = %ufo
@onready var obstacle: Obstacle = %Obstacle
@onready var coin: Coin = $Coin

var dt: float


func _ready() -> void:
	ufo.ufo_crashed.connect(handle_collision)
	ufo.ufo_picked_coin.connect(_handle_pickup_coin)


func handle_collision(_other: Area2D) -> void:
	get_tree().reload_current_scene.call_deferred()


func _handle_pickup_coin(ccoin: Coin) -> void:
	print("I'm adding " + str(ccoin.value))
	ccoin.queue_free()
