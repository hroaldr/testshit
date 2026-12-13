extends Node2D

var character_texture: Texture2D = preload("res://assets/Tiles/Characters/tile_0000.png")


func _ready() -> void:
	add_custom_sprite(character_texture, Vector2(128, 256))


func add_custom_sprite(texture: Texture2D, pos: Vector2) -> void:
	var sprite: Sprite2D = Sprite2D.new()
	sprite.texture = texture
	sprite.position = pos
	add_child(sprite)
