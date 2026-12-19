extends Button

signal mouse_hovered(name, tags)
signal data_returned(id)

export (int) var pos_id
var pos_name: String
var pos_tags = []
var valid: bool = false

func set_id(id: int):
	pos_id = id
	
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	var p_data = load(SexPosition.get_position_data(id)) as SexPosition
	valid = p_data.min_fitness <= pl.fitness_points
	$LowFitness.visible = not valid
	render()

func render():
	var data = load(SexPosition.get_position_data(pos_id)) as SexPosition
	pos_name = data.display_name
	pos_tags = []
	for tag in data.position_tags:
		pos_tags.append(SexPosition.get_tag_name(tag))
	
	
	$TextureRect.texture = data.position_icon
	$TextureRect.modulate.a = 0.5 if not valid else 1


func _on_PositionSelector_mouse_entered() -> void :
	emit_signal("mouse_hovered", pos_name, pos_tags)


func _on_PositionSelector_pressed() -> void :
	if valid:
		emit_signal("data_returned", pos_id)
