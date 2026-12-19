extends CanvasLayer

onready var panel_container = find_node("PanelContainer")

func _ready() -> void :
	hide()


func hide():
	panel_container.visible = false


func show():
	find_node("ResultContainer").visible = false
	find_node("NextButton").visible = true
	panel_container.visible = true


func _on_NextButton_pressed() -> void :
	if (Player.sex_timeline.advance()):
		hide()
	else:
		if Player.sex_partner.end_events == 1:
			hide()
			DialogueManager._start_dialogue("after_rent_payment")
			return
		if Player.sex_partner.rewarding == false:
			hide()
			_on_OkatButton_pressed()
			find_node("NextButton").visible = false
			find_node("ResultContainer").visible = true
			return
			
		
		
		find_node("NextButton").visible = false
		find_node("ResultContainer").visible = true
		
		
		
		
		
		
		
		var earning = Player.GNH_PAYRATE[Player.rating] * Player.sex_partner.max_poses
		earning += Player.sex_partner.wealth
		find_node("Earning").text = "+" + str(earning)
		var fit_bonus = 0.2 if Player.has_perk(Player.PERKS.FIT) else 0.0
		Player.money += earning * (Player.payrate_mulitplier + fit_bonus)
		
		Player.increace_time(Player.sex_partner.tier * 0.5)
		GameData.save_game()
		GameData.emit_signal("update_counters")
		
		
		
func _on_OkatButton_pressed() -> void :
	hide()
	GameData.emit_signal("transition_scene", "res://Scenes/Game.tscn")
	

func _on_sex_finished():
	show()
