extends PanelContainer

func render(perk_id):
	var data = Player.perks_data[str(perk_id)]
	
	
	$VBoxContainer / PerkName.text = data["name"]
	$VBoxContainer / PerkEffect.text = data["effect"]
	$VBoxContainer / PerkReason.text = data["condition"]

	
