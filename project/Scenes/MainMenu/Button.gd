extends Button


func _ready() -> void :
	
	visible = OS.has_feature("HTML5")





func _on_donatebtn_pressed() -> void :
	OS.shell_open("https://www.patreon.com/rxg")


