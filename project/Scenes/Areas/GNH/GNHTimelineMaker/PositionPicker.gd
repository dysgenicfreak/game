extends Button

signal picker_clicked(target)

export (int) var pos_id = - 1

func _ready():
	render()


func set_id(id: int):
	pos_id = id
	render()

func render():
	if pos_id != - 1:
		var data = load(SexPosition.get_position_data(pos_id)) as SexPosition
		$VBoxContainer / TextureRect.texture = data.position_icon
	else:
		var tex = load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/UnknownSpeaker.png")
		$VBoxContainer / TextureRect.texture = tex
		
	$VBoxContainer / Button.visible = (pos_id != - 1)

func _on_PositionPicker_pressed() -> void :
	emit_signal("picker_clicked", self)


func is_valid():
	return pos_id in SexPosition.ID.values()

func get_scene():
	var data = load(SexPosition.get_position_data(pos_id)) as SexPosition
	return data.scene_id


func _on_Button_pressed():
	set_id( - 1)
