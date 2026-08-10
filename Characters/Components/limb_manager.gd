@tool
extends Node2D
class_name LimbManager

@export_category("Limb Manager")

@export var root_limb: LimbComponent

@export var align_limbs: bool = false:
	set(value):
		align_limbs = value

		if value and is_inside_tree():
			align_all_limbs()


func _ready() -> void:
	if Engine.is_editor_hint():
		align_all_limbs()


func align_all_limbs() -> void:
	if not is_instance_valid(root_limb):
		return

	var character := get_parent()

	for child in character.get_children():
		if child is LimbComponent and child != root_limb:
			align_limb_to_root(child)


func align_limb_to_root(limb: LimbComponent) -> void:
	if limb.sprite.texture == null:
		return

	if root_limb.sprite.texture == null:
		return

	var direction := (
		limb.global_position - root_limb.global_position
	).normalized()

	if direction == Vector2.ZERO:
		return

	var root_rect := root_limb.sprite.get_rect()
	var limb_rect := limb.sprite.get_rect()

	var root_extent := get_rect_extent(root_rect, direction)
	var limb_extent := get_rect_extent(limb_rect, -direction)

	var distance := root_extent + limb_extent

	limb.global_position = (
		root_limb.global_position + direction * distance
	)


func get_rect_extent(rect: Rect2, direction: Vector2) -> float:
	var half_size := rect.size * 0.5

	return (
		abs(direction.x) * half_size.x
		+ abs(direction.y) * half_size.y
	)
