extends VBoxContainer

export (PackedScene) var sex_pos_button

func _ready() -> void :
	render()


func render():
	
	for child in get_children():
		child.queue_free()
		
	
	for sexpos_id in GameData.POSITIONS_DATA.keys():
		var sb = sex_pos_button.instance()
		add_child(sb)
		sb.render(sexpos_id)
