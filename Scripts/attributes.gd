extends Node
class_name Attributes

@export_category("Identity")
@export var character_name: String = "Unnamed"

@export_category("Core Stats")
@export_range(1, 5000, 1) var MaxBody: int = 100
@export_range(0, 999, 1) var Attack: int = 10
@export_range(0, 999, 1) var Defense: int = 5
@export_range(0, 999, 1) var Faith: int = 5
@export_range(0, 999, 1) var Agility: int = 10
