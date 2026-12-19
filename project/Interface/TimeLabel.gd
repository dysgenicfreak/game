extends PanelContainer


func _ready() -> void :
	
	GameData.connect("update_time", self, "_on_time_update")


func _on_time_update() -> void :
	var time_text: String = ""
	var hour: int = int(Player.time) % 12
	if hour == 0:
		hour = 12
	var pm = " PM" if ((Player.time / 12) > 1.0) else " AM"
	
	var minutes = fmod(Player.time, 1.0)
	var _fminutes = int(5 * int((minutes * 12)))
	_fminutes = str(_fminutes).pad_zeros(2)
	time_text = str(hour).pad_zeros(2) + ":" + _fminutes + pm
	
	
	
	var d_names = [
		"Monday", 
		"Tuesday", 
		"Wednesday", 
		"Thursday", 
		"Friday", 
		"Saturday", 
		"Sunday", 
	]
	
	var day_abr = "Day " + str(Player.days)
	$Label.text = day_abr + " - " + time_text


