extends Node2D


@export var encounter_scene: PackedScene


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	get_tree().change_scene_to_packed(encounter_scene)
