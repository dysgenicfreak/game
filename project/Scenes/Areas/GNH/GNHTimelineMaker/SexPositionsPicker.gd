extends HBoxContainer
export (NodePath) var node_o
export (PackedScene) var button


func populate( var poses):
	for child in get_children():
		child.queue_free()
	
	for i in range(poses):
		var b = button.instance()
		add_child(b)
		b.connect("picker_clicked", get_node(node_o), "open_selector")
