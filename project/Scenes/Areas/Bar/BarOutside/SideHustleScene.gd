extends CanvasLayer

signal finished

var closing = false
var playing = false
var bob_down = false
var christy_base_y = 0.0
var placeholder_base_y = 0.0

onready var christy_figure = $Control/ChristyFigure
onready var placeholder_figure = $Control/PlaceholderFigure


func _ready():
	christy_base_y = christy_figure.position.y
	placeholder_base_y = placeholder_figure.rect_position.y
	$Tween.connect("tween_all_completed", self, "_on_bob_completed")


func play():
	GameData.emit_signal("show_ui", false)
	if not playing:
		playing = true
		_start_bob()


func _start_bob():
	bob_down = not bob_down
	var offset = 6.0 if bob_down else 0.0
	$Tween.interpolate_property(christy_figure, "position:y", christy_figure.position.y, christy_base_y + offset, 0.6, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Tween.interpolate_property(placeholder_figure, "rect_position:y", placeholder_figure.rect_position.y, placeholder_base_y + offset, 0.6, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Tween.start()


func _on_bob_completed():
	if playing and not closing:
		_start_bob()


func record_seen():
	var christy = GameData.get_entity("christy")
	if christy != null:
		christy.side_hustle_seen += 1
		GameData.save_game()


func close_scene():
	if closing:
		return
	closing = true
	playing = false
	$Tween.stop(christy_figure)
	$Tween.stop(placeholder_figure)
	queue_free()
	GameData.emit_signal("show_ui", true)
	emit_signal("finished")


func _on_Leave_pressed():
	record_seen()
	close_scene()


func _on_Talk_pressed():
	record_seen()
	close_scene()
	DialogueManager._start_dialogue("christy_side_hustle_talk")
