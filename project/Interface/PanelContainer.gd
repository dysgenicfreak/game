extends PanelContainer

func render(id: int):
	
	var data = load(Effects.get_effect_data(id)) as Effects
	get_parent().visible = true
	$VBoxContainer / Label.text = data.effect_name
	$VBoxContainer / Reason.text = data.effect_condition
	$VBoxContainer / RichTextLabel.text = data.effect_description
	
	
	$VBoxContainer / Reason.visible = ($VBoxContainer / Reason.text != "")
	
	
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	var pmm = get_parent().get_node("PMM")
	pmm.text = "Performance X" + str(pl.performance_multiplier)
