extends Node2D

## EXPORTS----------------------
@export_category("Encounter Setup")
@export var enemy_scenes: Array[PackedScene]
@export var battle_background: Texture2D
@export var battle_music: AudioStream


## FUNCTIONS----------------------
func _ready() -> void:
	_apply_encounter_presentation()
	_spawn_enemies()


func _apply_encounter_presentation() -> void:
	$BattleBackground.texture = battle_background

	$AudioStreamPlayer.stream = battle_music
	if battle_music != null:
		$AudioStreamPlayer.play()


func _spawn_enemies() -> void:
	var enemy_positions: Array[Marker2D] = [
		$Enemies/EnemyPlacement,
		$Enemies/EnemyPlacement2,
	]

	if enemy_scenes.size() > enemy_positions.size():
		push_warning("This encounter has more enemies than placement markers.")

	var enemies_to_spawn := mini(enemy_scenes.size(), enemy_positions.size())

	for index in enemies_to_spawn:
		var enemy_scene := enemy_scenes[index]

		if enemy_scene == null:
			continue

		var enemy := enemy_scene.instantiate()
		$Enemies.add_child(enemy)
		enemy.position = enemy_positions[index].position
		
		var limb_manager := enemy.get_node("LimbManager") as LimbManager
		limb_manager.limb_selected.connect(_on_enemy_limb_selected)

## Once GameState has been implemented, review this so it can pull the encounter data if the same encounter happens repeatedly
##func check_saved_state():
##	if $GameState.has_saved_limb_health(encounter_id, enemy_id, limb.limb_id):
##		limb.initialize_from_saved(GameState.get_saved_limb_health)
##	else:
##		limb.initialize_as_new()

func _on_enemy_limb_selected(limb: LimbComponent) -> void:
	$CombatHUD.show_selected_limb(limb)
	
