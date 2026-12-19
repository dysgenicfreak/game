extends CanvasLayer

signal result_done


func _ready() -> void :
	hide_children()


func hide_children(hide = true):
	get_child(0).visible = not hide


func start(name: String, time: float):
	hide_children(false)
	find_node("ActionName").text = name
	
	var player = find_node("AnimationPlayer")
	player.stop()
	player.play("progress")
	player.playback_speed = 4 / time
	yield(player, "animation_finished")
	hide_children()
	emit_signal("result_done")
