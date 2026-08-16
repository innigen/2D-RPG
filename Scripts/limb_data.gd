@tool
extends Node2D
class_name LimbComponent

## EXPORTS----------------------
@onready var sprite: Sprite2D = $Sprite2D
@export var limb_sprite: Texture2D:
	set(value):
		limb_sprite = value
		if is_node_ready():
			sprite.texture = value
			_sync_hitbox_to_sprite()
@export var max_health: int = 20
@export var is_vital: bool = false
@export var display_name: String = "Unnamed Limb"
@onready var limb_area: Area2D = $LimbArea
@onready var collision_shape: CollisionShape2D = $LimbArea/CollisionShape2D


## VARIABLES----------------------
var current_health: int = -1

## SIGNALS----------------------
signal selected(limb: LimbComponent)


## FUNCTIONS----------------------
func _ready() -> void:
	sprite.texture = limb_sprite
	current_health = max_health
	_sync_hitbox_to_sprite()

## First time combat instance
func initialize_as_new() -> void:
	current_health = max_health

## Further combat instances
func load_health(saved_health: int) -> void:
	current_health = clampi(saved_health, 0, max_health)

func _sync_hitbox_to_sprite() -> void:
	if sprite.texture == null:
		return

	var shape := collision_shape.shape as RectangleShape2D

	var sprite_rect := sprite.get_rect()
	
	shape.size = sprite_rect.size
	collision_shape.position = sprite_rect.get_center()
	limb_area.position = sprite.position
	limb_area.rotation = sprite.rotation
	limb_area.scale = sprite.scale


func _on_target_area_input_event(_viewport: Node, event: InputEvent, _shape_index: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		selected.emit(self)
