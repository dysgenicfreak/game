extends PanelContainer

export (PackedScene) var icon_viewer

onready var container = $VBoxContainer / ScrollContainer / Contaienr

func _ready() -> void :
	populate()
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	pl.connect("story_items_updated", self, "populate")
	
func populate():
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	
	
	for i in container.get_children():
		i.queue_free()
	
	
	
	for item in pl.story_items:
		var n = icon_viewer.instance()
		container.add_child(n)
		n.render(item)
		n.connect("mouse_in", self, "_on_item_mouse_in")
		n.connect("mouse_out", self, "_on_item_mouse_out")
		
		if item == StoryItem.ID.SEX_CATALOGUE:
			n.connect("pressed", self, "_show_sex_catalogue")


func _on_item_mouse_in(item_id):
	var data = StoryItem.get_item_data(item_id) as StoryItem
	if data != null:
		$VBoxContainer / Info / VBoxContainer / ItemName.text = data.item_name
		$VBoxContainer / Info / VBoxContainer / ItemDescription.text = data.item_description


func _on_item_mouse_out():
	$VBoxContainer / Info / VBoxContainer / ItemName.text = ""
	$VBoxContainer / Info / VBoxContainer / ItemDescription.text = ""


func _show_sex_catalogue():
	get_node("../../../..").show_window(3)
