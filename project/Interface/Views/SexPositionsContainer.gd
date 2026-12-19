extends VBoxContainer

export (PackedScene) var sex_position


func _ready():
	render()

func render():
	
	for child in get_children():
		child.queue_free()
		
	
	for sexpos_id in Player.positions.owned_positions:
		var sb = sex_position.instance()
		add_child(sb)
		sb.show_only = true
		sb.render(sexpos_id)
		


