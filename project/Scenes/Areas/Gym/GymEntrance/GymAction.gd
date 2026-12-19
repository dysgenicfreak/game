extends PanelContainer

signal execute_action


func _ready():
	show(false)



func render(action):
	show()
	$Error.visible = false
	$VBoxContainer / ActionName.text = action["name"]
	$VBoxContainer / IconContainer / ActionIcon.texture = action["icon"]
	$VBoxContainer / ActionTime.text = "Time : " + str(action["time"]) + " Hours."
	$VBoxContainer / Actions / StartButton / HBoxContainer / ActionCost.text = str(action["cost"])
	$VBoxContainer / Benefits.text = action["reward"]

func render_error(msg: String):
	show()
	$Error.visible = true
	$Error.text = msg
	yield(get_tree().create_timer(5), "timeout")
	$Error.visible = false


func _on_Button_pressed():
	emit_signal("execute_action")


func show(h = true):
	get_parent().visible = h
	

func _on_QuitBUtton_pressed():
	get_parent().visible = false
