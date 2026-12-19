extends TextureRect


export (int) var item_id = 0
export (NodePath) var manager_path

var selected = false


func _on_Ingredient_mouse_entered():
	if selected:
		return
	$AnimationPlayer.play("grow")


func _on_Ingredient_mouse_exited():
	if selected:
		return
	$AnimationPlayer.play("shrink")


func _on_Ingredient_gui_input(event):
	if selected:
		return
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == 1:
			var manager = get_node(manager_path)
			if (manager.add_ingredient(item_id)):
				set_selected(true)
			else:
				set_selected(false)


func reset():
	set_selected(false)


func set_selected(sel: bool):
	selected = sel
	if sel:
		$AnimationPlayer.play("shrink")
	modulate.a = 1 if not selected else 0.5
