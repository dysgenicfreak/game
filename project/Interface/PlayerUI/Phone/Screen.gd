extends TextureRect






func _ready() -> void :
	show_screen(0)
	
	check_gnh_app()

func check_gnh_app():
	
	var lana = GameData.get_entity("lana")
	if lana != null:
		if not lana.accepted_at_gnh:
			$MainScreen / VBoxContainer / CenterContainer / AppsContainer / GNHApp.visible = false
		else:
			$MainScreen / VBoxContainer / CenterContainer / AppsContainer / GNHApp.visible = true
func hide_all_children():
	for child in get_children():
		child.visible = false


func show_screen(index: int):
	hide_all_children()
	get_child(index).visible = true


func _on_Tasks_pressed() -> void :
	show_screen(5)
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	pl.set_new_tasks(0)
	get_parent().check_notifications()
	var task_cat = get_child(5).find_node("TasksCategory")
	task_cat.get_parent().set_view(0)
	

func _on_Gallery_pressed() -> void :
	CanvasGallery.get_node("GalleryScreen").visible = true
	get_parent().emit_signal("close_phone")


func _on_Messasges_pressed() -> void :
	show_screen(3)
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	pl.set_new_messages(0)
	get_parent().check_notifications()


func _on_Achievemets_pressed() -> void :
	show_screen(4)


func _on_GNH_pressed() -> void :
	show_screen(6)
	
	$GNHApp.populate()


func _on_Cheats_pressed() -> void :
	show_screen(1)


func _on_Preferences_pressed() -> void :
	show_screen(8)


func _on_BackButton_pressed() -> void :
	var tasks_screen = get_child(5)
	if tasks_screen.visible:
		var task_cat = tasks_screen.find_node("TasksCategory")
		if task_cat.visible:
			show_screen(0)
		else:
			task_cat.get_parent().set_view(0)
	else:
		show_screen(0)


func _on_HomeButton_pressed() -> void :
	get_parent().emit_signal("close_phone")


func _on_Renamer_pressed():
	show_screen(7)
