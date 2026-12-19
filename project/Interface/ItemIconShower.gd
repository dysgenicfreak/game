extends PanelContainer
signal pressed
signal mouse_in(data)
signal mouse_out

var item_id: int

func render(id: int):
	item_id = id
	var data = StoryItem.get_item_data(id) as StoryItem
	$TextureRect.texture = data.item_texture




func _on_TextureRect_mouse_entered() -> void :
	emit_signal("mouse_in", item_id)


func _on_TextureRect_mouse_exited() -> void :
	emit_signal("mouse_out")


func _on_ItemIconShower_gui_input(event):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == 1:
			emit_signal("pressed")
