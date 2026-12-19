extends PanelContainer


func _ready():
	set_view(0)


func set_view(index):
	for i in get_child_count():
		get_child(i).visible = (index == i)
