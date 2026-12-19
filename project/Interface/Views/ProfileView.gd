extends PanelContainer

signal render_character


func _ready() -> void :

	
	update_meters()
	
	
	find_node("Outfits").custom_character = Player.character




func update_meters():
	find_node("HealthMeter").set_value(Player.health)
	find_node("FitnessMeter").set_value(Player.fitness)
	find_node("HappinessMeter").set_value(Player.happiness)
	find_node("HungerMeter").set_value(Player.hunger)



func _on_Outfits_update_outfit() -> void :
	emit_signal("render_character")
