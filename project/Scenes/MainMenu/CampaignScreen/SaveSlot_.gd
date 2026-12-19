extends PanelContainer

var empty: = false

func _ready() -> void :
	pass


func set_empty(e):
	empty = e
	
	
	find_node("EmptyLabel").visible = empty
	find_node("PlayerName").visible = not empty
	find_node("InfoContainer").visible = not empty
	find_node("Character").visible = not empty
	$CharacterPanel / TextureRect.visible = true

func render(dict):
	var character = dict["character"]
	find_node("PlayerName").text = character["name"]
	find_node("LevelLabelText").text = str(dict["energy"])
	find_node("MoneyLabelText").text = str(dict["money"])
	find_node("DayLabel").text = "Day : " + str(dict["days"])
	$CharacterPanel / UniversalBG.overrided_area = dict["my_area"]
	$CharacterPanel / UniversalBG.overrided_scene = dict["my_area_scene"]
	$CharacterPanel / UniversalBG.render()
	$CharacterPanel / UniversalBG.bring_upfront()
	$CharacterPanel / TextureRect.visible = false
	render_character(GameData.decode_character(character))


func render_character(character):
	find_node("Character").render_character(character)
