@tool
extends Node2D
class_name LimbComponent

@onready var sprite: Sprite2D = $Sprite2D

@export var limb_sprite: Texture2D:
	set(value):
		limb_sprite = value
		if is_node_ready():
			sprite.texture = value

func _ready() -> void:
	sprite.texture = limb_sprite
