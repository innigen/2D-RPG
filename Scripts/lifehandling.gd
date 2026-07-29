extends Node
class_name LifeHandling

signal changed(CurrentBody: int, MaxBody: int)
signal death

var CurrentBody: int
@onready var attributes: Attributes = owner.get_node("Attributes")

func _ready() -> void:
	attributes = owner.get_node("Attributes")
	## Below likely needs to be changed - do not want max body in every fight
	CurrentBody = attributes.MaxBody

## Hit function - can be called during attackes. Will have to update logic for fear/statuses/weaknesses/resistances
func Hit(amount: int) -> void:
	CurrentBody = clamp(CurrentBody - amount, 0, attributes.MaxBody)
	changed.emit(CurrentBody, owner.attributes.MaxBody)
	
	if CurrentBody <= 0:
		death.emit()
