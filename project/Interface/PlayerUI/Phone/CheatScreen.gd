extends PanelContainer

func _on_ApplyButton_pressed() -> void :
	
	var cheat = $VBoxContainer / CenterContainer / VBoxContainer / CheatCodeLabel.text
	
	
	if GameData.patreon_build:
		match cheat:
			"templeoftheevil":
				Player.money += 50
				GameData.emit_signal("update_counters")
				show_cheat_notification()
				pass
			
			"shitloadofmoney":
				Player.money = 1000000
				GameData.emit_signal("update_counters")
				show_cheat_notification()
				pass
			
			"maxEnergy":
				Player.energy = 20
				GameData.emit_signal("update_counters")
				show_cheat_notification()
				pass
	
	
	match cheat:
		"weballergy":
			Player.my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.HAT_DISCORD_HEADSET)
			show_cheat_notification()
			pass
		
		
	$VBoxContainer / CenterContainer / VBoxContainer / CheatCodeLabel.text = ""


func show_cheat_notification():
	GameData.get_notification_manager().add_label_notification(
		"Cheat code activated", 
		load("res://Interface/PlayerUI/Phone/GFX/CheatCodes.png")
		)
	
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.unlock_achievement(Achievements.IDS.USE_CHEAT_CODE)
