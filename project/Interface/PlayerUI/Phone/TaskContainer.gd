extends PanelContainer





onready var label = $Task_data / HBoxContainer / TaskInstructinos


func render(ins: String):
	label.text = ""
	label.bbcode_enabled = true
	label.bbcode_text = ins
	
