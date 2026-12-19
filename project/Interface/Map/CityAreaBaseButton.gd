extends TextureButton

var selected: bool = false
export (int) var area_code

onready var manager = get_node("../..")


func _ready() -> void :
	
	var p_entity = GameData.get_entity("player")
	if p_entity != null:
		disabled = not Player.sandbox_mode and not (area_code in p_entity.discovered_areas)
		if GameData.DEBUG_VERBOSE:
			print(p_entity.discovered_areas)

func check_selected():
	selected = manager.goto_area == area_code
	
	
	find_node("Indicator").visible = selected


func _on_pressed() -> void :
		
	if manager.find_node("Navigation").can_move:
		if (area_code == manager.goto_area):
			manager.change_area()
			return
		manager.emit_signal("find_path", area_code)
		manager.goto_area = area_code
		manager.intentional = true
	else:
		print("Navigation can not move")






