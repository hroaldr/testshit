extends Node2D

const CHARACTER_SPEED: int = 500

var sprite: Sprite2D
var texture: Texture2D = preload("res://assets/Tiles/Characters/tile_0000.png")


func _ready() -> void:
	sprite = Sprite2D.new()
	sprite.texture = texture
	sprite.position = Vector2.ZERO + sprite.texture.get_size()
	add_child(sprite)
	
	var a: float = 0.1
	var b: float = 0.2
	
	var real_sum: float = a + b
	var expected_sum: float = 0.3
	
	print("real sum: " + str(real_sum))
	print("expected dsum: " + str(expected_sum))
	print(real_sum == expected_sum)
	


func _process(delta: float) -> void:
	sprite.position += Vector2.RIGHT * delta * CHARACTER_SPEED
