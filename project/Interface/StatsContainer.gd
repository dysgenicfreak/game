extends CanvasLayer


var ui_elements = []


func _ready() -> void :

	ui_elements.append($Counters)
	ui_elements.append($TimeLabel)
	ui_elements.append($ToolsPanel)
	ui_elements.append($InterfaceWindows)

func show(show: bool = true):
	for item in ui_elements:
		if item != $InterfaceWindows:
			item.visible = show
