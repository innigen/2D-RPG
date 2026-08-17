extends CanvasLayer

@export var hide_ui_texture: Texture2D
@export var show_ui_texture: Texture2D

func _ready() -> void:
	$HideUI.texture_normal = hide_ui_texture

func _on_hide_ui_pressed() -> void:
	$Interface.visible = not $Interface.visible
	
	if $Interface.visible:
		$HideUI.texture_normal = hide_ui_texture
	else: 
		$HideUI.texture_normal = show_ui_texture

	
func show_selected_limb(limb: LimbComponent) -> void: 
	$Interface/SelectedLimbName.text = limb.display_name
