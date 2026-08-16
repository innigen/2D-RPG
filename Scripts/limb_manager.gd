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
			align_limbs = false

signal limb_selected(limb: LimbComponent)


func _ready() -> void:
	for child in get_children():
		child.selected.connect(_on_child_limb_selected)


func _on_child_limb_selected(limb: LimbComponent) -> void:
	limb_selected.emit(limb)

func align_all_limbs() -> void:
	if not is_instance_valid(root_limb):
		push_warning("LimbManager: No root limb has been assigned.")
		return

	if not is_instance_valid(root_limb.sprite):
		push_warning("LimbManager: Root limb has no Sprite2D.")
		return

	if root_limb.sprite.texture == null:
		push_warning("LimbManager: Root limb has no sprite texture.")
		return

	var character := get_children()

	if character == null:
		return

	for child in character:
		if child is LimbComponent and child != root_limb:
			align_limb_to_root(child)


func align_limb_to_root(limb: LimbComponent) -> void:
	if not is_instance_valid(limb.sprite):
		return

	if limb.sprite.texture == null:
		return

	# Determine which direction the limb is from the root.
	var direction := limb.global_position - root_limb.global_position

	if direction.length_squared() < 0.001:
		return

	direction = direction.normalized()

	# Find how far the edge of each sprite is from its center
	# in the direction of the other sprite.
	var root_extent := get_sprite_extent(
		root_limb.sprite,
		direction
	)

	var limb_extent := get_sprite_extent(
		limb.sprite,
		-direction
	)

	# Distance required for the two edges to touch.
	var required_distance := root_extent + limb_extent

	# Move the limb into position.
	limb.global_position = (
		root_limb.global_position
		+ direction * required_distance
	)


func get_sprite_extent(
	sprite: Sprite2D,
	direction: Vector2
) -> float:

	var rect := sprite.get_rect()

	var half_width := rect.size.x * 0.5
	var half_height := rect.size.y * 0.5

	return (
		abs(direction.x) * half_width
		+ abs(direction.y) * half_height
	)
