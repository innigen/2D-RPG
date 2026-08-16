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


func _on_enemy_limb_selected(limb: LimbComponent) -> void:
	$CombatHUD.show_selected_limb(limb)
