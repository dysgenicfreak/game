extends TextureButton



func _on_MsgButton_pressed() -> void :
	
	get_tree().current_scene.find_node("MessagesCanvasLayer").show()
	GameData.emit_signal("update_messages")
