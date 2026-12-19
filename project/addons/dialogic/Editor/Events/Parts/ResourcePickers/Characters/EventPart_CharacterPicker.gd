tool
extends "res://addons/dialogic/Editor/Events/Parts/EventPart.gd"



export (bool) var allow_no_character: = false


onready var picker_menu = $HBox / MenuButton
onready var icon = $HBox / Icon


func _ready():
	
	
	
	var event_node = get_node("../../../../../../../..")
	if event_node.get_node_or_null("AllowNoCharacter"):
		allow_no_character = true
	
	
	picker_menu.connect("about_to_show", self, "_on_PickerMenu_about_to_show")



func load_data(data: Dictionary):
	
	.load_data(data)
	
	
	update_to_character()



func get_preview():
	return ""



func update_to_character():
	if event_data["character"] != "":
		if event_data["character"] == "[All]":
			picker_menu.text = "All characters"
			icon.modulate = Color.white
		else:
			for ch in DialogicUtil.get_character_list():
				if ch["file"] == event_data["character"]:
					picker_menu.text = ch["name"]
					icon.modulate = ch["color"]
	else:
		if allow_no_character:
			picker_menu.text = "No Character"
		else:
			picker_menu.text = "Select Character"
		icon.modulate = Color.white



func _on_PickerMenu_selected(index, menu):
	var metadata = menu.get_item_metadata(index)
	
	event_data["character"] = metadata.get("file", "")
	
	update_to_character()
	
	
	data_changed()


func _on_PickerMenu_about_to_show():
	build_PickerMenu()


func build_PickerMenu():
	picker_menu.get_popup().clear()
	var folder_structure = DialogicUtil.get_characters_folder_structure()

	
	build_PickerMenuFolder(picker_menu.get_popup(), folder_structure, "MenuButton")



func build_PickerMenuFolder(menu: PopupMenu, folder_structure: Dictionary, current_folder_name: String):
	var index = 0
	
	
	if menu == picker_menu.get_popup():
		if allow_no_character:
			menu.add_item("No character")
			menu.set_item_metadata(index, {"file": ""})
			menu.set_item_icon(index, get_icon("GuiRadioUnchecked", "EditorIcons"))
			index += 1

		
		if event_data["event_id"] == "dialogic_003":
			menu.add_item("All characters")
			menu.set_item_metadata(index, {"file": "[All]"})
			menu.set_item_icon(index, get_icon("GuiEllipsis", "EditorIcons"))
			index += 1
	
	
	for folder_name in folder_structure["folders"].keys():
		var submenu = PopupMenu.new()
		menu.add_submenu_item(folder_name, build_PickerMenuFolder(submenu, folder_structure["folders"][folder_name], folder_name))
		menu.set_item_icon(index, get_icon("Folder", "EditorIcons"))
		menu.add_child(submenu)
		index += 1
	
	var files_info = DialogicUtil.get_characters_dict()
	for file in folder_structure["files"]:
		menu.add_item(files_info[file]["name"])
		
		
		menu.set_item_icon(index, load("res://addons/dialogic/Images/Resources/character.svg"))
		menu.set_item_metadata(index, {"file": file})
		index += 1
	
	if not menu.is_connected("index_pressed", self, "_on_PickerMenu_selected"):
		menu.connect("index_pressed", self, "_on_PickerMenu_selected", [menu])
	
	menu.name = current_folder_name
	return current_folder_name
