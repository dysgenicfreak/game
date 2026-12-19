extends ScrollContainer

export (PackedScene) var icon_viewer

onready var container = $InventoryViewer

func _ready() -> void :
	populate()
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	yield(get_tree(), "idle_frame")
	pl.connect("inventory_updated", self, "populate")
	populate()
	
	
func populate():
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	
	
	for i in container.get_children():
		i.queue_free()
	
	
	
	if pl.inventory == null:
		return
	for item in pl.inventory.items.keys():
		var item_id = int(item)
		var item_count = pl.inventory.items[item]
		var n = icon_viewer.instance()
		container.add_child(n)
		n.render(item_id, item_count)
		n.connect("use_item", self, "_on_use_item")


func _on_use_item(item_id):
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	pl.use_inventory_item(item_id)
