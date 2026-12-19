extends Node2D


var taken = false


func _ready():
	render()

func render():
	var pl = GameData.get_entity("player")
	if pl == null:
		queue_free()
		return
	taken = pl.bathroom_meds_taken
	
	if taken:
		queue_free()

func take_meds():
	if taken:
		return
	var pl = GameData.get_entity("player")
	if pl == null:
		return

	pl.bathroom_meds_taken = true
	pl.add_inventory_item(InventoryItem.ID.STD_MEDS, 4)
	taken = true
	render()
	
	
	
