extends PanelContainer

export (NodePath) var no_scenes_path
signal check_buttons

var current_view: = 0


func set_view(view_index: int):
	get_node(no_scenes_path).visible = false
	current_view = view_index
	$Characters.visible = (view_index == 0)
	$PanelContainer / ScenesSelector.visible = (view_index != 0)
	emit_signal("check_buttons")
	
	
