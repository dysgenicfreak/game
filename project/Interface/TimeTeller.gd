extends PanelContainer


export (Array, Texture) var time_icons

func _ready() -> void :
	
	GameData.connect("update_time", self, "_on_time_update")


func _on_time_update() -> void :
	var time_text: String
	var hour = int(Player.time) % 12
	if hour == 0:
		hour = 12
	var pm = " PM" if ((Player.time / 12) > 1.0) else " AM"
	var minutes = fmod(Player.time, 1.0)
	var _fminutes = int(5 * int((minutes * 12)))
	_fminutes = str(_fminutes).pad_zeros(2)
	time_text = str(hour).pad_zeros(2) + ":" + _fminutes + pm

	$IconHolder / TextureRect2 / TimeLabel.text = time_text
	update_icon()


func update_icon():
	var index: = 0
	
	if (Player.time >= 4) and (Player.time < 10):
		index = 0
	elif (Player.time >= 10) and (Player.time < 16):
		index = 1
	elif (Player.time >= 16) and (Player.time < 22):
		index = 2
	else:
		index = 3
	
	$IconHolder / TimeIcon.texture = time_icons[index]
			
