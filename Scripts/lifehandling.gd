extends Node
class_name LifeHandling

signal changed(CurrentBody: int, MaxBody: int)
signal death

var CurrentBody: int
@onready var attributes: Attributes = owner.get_node("Attributes")

func _ready() -> void:
	attributes = owner.get_node("Attributes")
	CurrentBody = attributes.MaxBody

func Hit(amount: int) -> void:
	CurrentBody = clamp(CurrentBody - amount, 0, attributes.MaxBody)
	changed.emit(CurrentBody, owner.Attributes.MaxBody)
	
	if CurrentBody <= 0:
		death.emit()
