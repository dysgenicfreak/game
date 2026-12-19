extends PanelContainer

signal update_outfit()

var outfit_button: PackedScene = preload("res://Interface/Views/OutfitsScreen/OutfitButtonGrid.tscn")
var outfit_cp: PackedScene = preload("res://Interface/Views/OutfitsScreen/OutFiltColorPicker.tscn")
var selected_outfit: Outfit = null
var custom_character: CustomCharacter
onready var colors_container = find_node("CustomColorsContainer")

var filters = {
	"99": {
		"name": "All", 
		"tags": [], 
	}, 
	"98": {
		"name": "Equipped", 
		"tags": [], 
	}, 
	"0": {
		"name": "Full outfits", 
		"tags": [Outfit.CLOTHES_TYPE.FULL_BODY], 
	}, 
	"1": {
		"name": "Top", 
		"tags": [Outfit.CLOTHES_TYPE.TOP], 
	}, 
	"2": {
		"name": "Bottom", 
		"tags": [Outfit.CLOTHES_TYPE.LEGS], 
	}, 
	"3": {
		"name": "Underwears", 
		"tags": [Outfit.CLOTHES_TYPE.UNDERWEAR, Outfit.CLOTHES_TYPE.BRA], 
	}, 
	"4": {
		"name": "Hats", 
		"tags": [Outfit.CLOTHES_TYPE.HAT], 
	}, 
	"5": {
		"name": "Glasses", 
		"tags": [Outfit.CLOTHES_TYPE.GLASSES], 
	}, 
}


func _ready() -> void :
	fill()
	
	
	set_filters()
	show_color_pickers()

func set_filters():
	var menu_button = find_node("OutfitsFilter")
	
	for i in filters.keys():
		
		var filter_name = filters[i]["name"]
		menu_button.add_item(filter_name, int(i))
		
	
func fill(filter = null):
	
	var container = find_node("OutfitsContainer")
	
	for child in container.get_children():
		child.queue_free()
		
	
	
	var filtered_list = Player.my_outfit_bag.owned_outfits
	
	if (filter != null):
		filtered_list = filter
		pass
	
	for outfit in filtered_list:
		var b = outfit_button.instance()
		var bb = container.add_child(b)
		b.set_outfit(outfit)
		
		
		b.connect("outfit_selected", self, "_on_outfit_selected")


func create_custom_colors():
	
	for child in colors_container.get_children():
		child.queue_free()
	
	
	if selected_outfit:
		for i in range(selected_outfit.max_colors):
			var b = outfit_cp.instance()
			colors_container.add_child(b)
			var label = selected_outfit.color_names[i]
			b.set_label(label)
			b.index = i
			var c = Color(custom_character.presets_indexes[str(selected_outfit.id)]["custom_colors"][i])
			b.set_color(c)
			
			b.connect("color_changed", self, "_on_outfit_color_changed")
		
		
		var v = custom_character.presets_indexes[str(selected_outfit.id)]["use_custom"]
		find_node("UseCustomColorsButton").pressed = v
		
		


func update_outfit_buttons():
	for child in find_node("OutfitsContainer").get_children():
		child.render()


func _on_PresetChanger_index_changed(index) -> void :
	find_node("PresetChanger").set_label("Palette " + str(index + 1))
	
	
	if selected_outfit:
		
		custom_character.presets_indexes[str(selected_outfit.id)]["preset_index"] = index
		emit_signal("update_outfit")

func _on_outfit_selected(data: Outfit):
	selected_outfit = data
	
	find_node("SlectedOutfitIcon").texture = data.icon
	find_node("Type").text = str(data.type)
	find_node("SelectedOutfitName").text = data.outfit_name
	
	
	find_node("PresetChanger").set_max_range(data.presets.size())
	
	custom_character.build_outfits_data()
	var cur_index = custom_character.presets_indexes[str(selected_outfit.id)]["preset_index"]
	find_node("PresetChanger").index = cur_index
	find_node("PresetChanger").set_label("Palette " + str(cur_index + 1))
	
	
	var already_equipped = Player.my_outfit_bag.is_outfit_equipped(selected_outfit.id)
	if not already_equipped:
		find_node("EquipButton").text = "Equip"
	else:
		find_node("EquipButton").text = "Unequip"

	
	
	create_custom_colors()

func _on_outfit_color_changed(color: Color, index):
	
	custom_character.presets_indexes[str(selected_outfit.id)]["custom_colors"][index] = color.to_html()
	emit_signal("update_outfit")

func _on_EquipButton_pressed() -> void :
	Player.character = custom_character
	if selected_outfit != null:
		var already_equipped
		already_equipped = Player.my_outfit_bag.is_outfit_equipped(selected_outfit.id)
		if not already_equipped:
			
			find_node("EquipButton").text = "UnEquip"
			Player.my_outfit_bag.equip_outfit(selected_outfit.id)
		else:
			
			find_node("EquipButton").text = "Equip"
			Player.my_outfit_bag.unequip_outfit(selected_outfit.id)
			
	
	
	update_outfit_buttons()
	emit_signal("update_outfit")


func _on_CheckButton_toggled(button_pressed: bool) -> void :
	if selected_outfit:
		custom_character.presets_indexes[str(selected_outfit.id)]["use_custom"] = button_pressed
		show_color_pickers()
		emit_signal("update_outfit")


func _on_OutfitsFilter_item_selected(index: int) -> void :
	var new_filter = []
	var menu_button = find_node("OutfitsFilter")
	var item_id = menu_button.get_item_id(index)

	for tag in filters[str(item_id)]["tags"]:
		new_filter += Player.my_outfit_bag.get_outfits_with_tag(tag)
	
	if item_id == 99:
		fill()
	elif item_id == 98:
		
		fill(Player.my_outfit_bag.equipped_outfits)
	else:
		fill(new_filter)


func show_color_pickers():
	if custom_character == null:
		return
	var s = custom_character.presets_indexes[str(selected_outfit.id)]["use_custom"]
	colors_container.visible = s
	print(s)


func _on_QuickEquip_pressed():
	$QuickEquip.populate(0)


func _on_SaveCurrent_pressed():
	$QuickEquip.populate(1)
