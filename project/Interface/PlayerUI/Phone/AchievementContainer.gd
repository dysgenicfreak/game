extends PanelContainer







func render(title: String, text: String, icon = null):
	$HBoxContainer / VBoxContainer / Title.text = title
	$HBoxContainer / VBoxContainer / Label.text = text
	
	if icon != null:
		$HBoxContainer / AchIcon.texture = icon
