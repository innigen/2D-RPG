extends Node
class_name Attributes

@export_category("Identity")
@export var character_name: String = "Unnamed"
@export var Classification: String = "Unset"


@export_category("Attributes")
@export_range(1, 5000, 1) var MaxBody: int = 100
@export_range(0, 999, 1) var Strength: int = 10
@export_range(0, 999, 1) var Armor: int = 5
@export_range(0, 999, 1) var Faith: int = 5
@export_range(0, 999, 1) var Agility: int = 10
