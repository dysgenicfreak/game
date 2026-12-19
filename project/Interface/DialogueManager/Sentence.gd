extends RichTextLabel

signal sentence_finished
onready var timer = get_tree().current_scene.find_node("OneSecondTimer")

var playing = false


func is_playing() -> bool:
	return playing


func start_playing():
	percent_visible = 0
	var tween_time = (text.length() * 1.0 / 40.0) as float
	$Tween.stop_all()
	$Tween.interpolate_property(self, "percent_visible", 0, 1, tween_time)
	$Tween.start()
	timer.start(tween_time)
	playing = true
	yield(timer, "timeout")
	emit_signal("sentence_finished")
	playing = false

func finish():
	$Tween.stop_all()
	percent_visible = 1
	playing = false
	emit_signal("sentence_finished")
