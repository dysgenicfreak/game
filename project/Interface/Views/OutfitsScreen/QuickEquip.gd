extends PanelContainer

var mode: = 0




func _ready():
	visible = false


func populate(m = 0):
	visible = true
	mode = m
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	var title = "Quick Equip" if mode == 0 else "Choose a slot to save"
	$CenterContainer / VBoxContainer / Title.text = title
	
	var cont = $CenterContainer / VBoxContainer / ScrollContainer / Vbox
	
	for child in cont.get_children():
		child.queue_free()
	
	
	var start_index = 0 if mode == 0 else 3
	for i in range(start_index, pl.saved_outfits.size()):
		var dat = pl.saved_outfits[i]
		
		var b = Button.new()
		cont.add_child(b)
		b.text = dat["name"]
		b.connect("pressed", self, "button_clicked", [i])
		
		
		b.rect_min_size = Vector2(250, 70)
	

func button_clicked(ind: int):
	if mode == 0:
		quick_equip(ind)
	else:
		save_outfit(ind)
	visible = false


func quick_equip(ind: int):
	print_debug("Quick equip : " + str(ind))
	
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	Player.my_outfit_bag.equipped_outfits = pl.saved_outfits[ind]["equipped"].duplicate()
	Player.character.outfit = Player.my_outfit_bag.equipped_outfits.duplicate()
	get_parent().update_outfit_buttons()
	get_parent().emit_signal("update_outfit")


func save_outfit(ind: int):
	print_debug("Save outfit : " + str(ind))
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	pl.saved_outfits[ind]["equipped"] = Player.my_outfit_bag.equipped_outfits.duplicate()
	get_parent().emit_signal("update_outfit")
	GameData.save_game()


func hide():
	visible = false
