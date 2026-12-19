extends Button

signal outfit_selected(outfit_data)

var outfit_id = GameData.OUTFIT_CODES.NAKED
var equipped: = false
var patreon_only: = false
var outfit_data: Outfit
var data: Outfit




func set_outfit(code):
	outfit_id = code as int
	
	render()

func render():
	data = Player.my_outfit_bag.get_outfit_data(outfit_id)
	
	equipped = outfit_id in Player.character.outfit
	
	
	patreon_only = data.patreon_only
	
	
	find_node("OutfitName").text = data.outfit_name
	find_node("PatreonIcon").visible = patreon_only
	find_node("EquippedIcon").visible = equipped


func _on_OutfitButtonBase_pressed() -> void :
	emit_signal("outfit_selected", data)
