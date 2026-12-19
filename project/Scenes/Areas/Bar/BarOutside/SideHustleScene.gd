extends CanvasLayer

signal finished

var tween = null
var christy_base_y = 0.0
var silhouette_base_y = 0.0


func _ready():
	christy_base_y = $Control/ChristyFigure.rect_position.y
	silhouette_base_y = $Control/Silhouette.rect_position.y


func play():
	get_tree().paused = false
	var sex_scenes = GameData.sex_scene_player()
	if sex_scenes != null:
		sex_scenes.purge_all_sex_scenes()
	var game_node = get_node_or_null("/root/Game")
	if game_node != null:
		game_node.visible = true
	var areas_node = get_node_or_null("/root/Game/Areas")
	if areas_node != null:
		areas_node.visible = true
	GameData.emit_signal("show_ui", false)
	_start_bob_tween()


func _start_bob_tween():
	if tween != null:
		tween.queue_free()
	tween = Tween.new()
	add_child(tween)
	tween.interpolate_property($Control/ChristyFigure, "rect_position:y", christy_base_y, christy_base_y - 6, 0.6, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	tween.interpolate_property($Control/ChristyFigure, "rect_position:y", christy_base_y - 6, christy_base_y, 0.6, Tween.TRANS_SINE, Tween.EASE_IN_OUT, 0.6)
	tween.interpolate_property($Control/Silhouette, "rect_position:y", silhouette_base_y, silhouette_base_y - 6, 0.6, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	tween.interpolate_property($Control/Silhouette, "rect_position:y", silhouette_base_y - 6, silhouette_base_y, 0.6, Tween.TRANS_SINE, Tween.EASE_IN_OUT, 0.6)
	tween.connect("tween_all_completed", self, "_start_bob_tween")
	tween.start()


func _close():
	queue_free()
	GameData.emit_signal("show_ui", true)
	emit_signal("finished")


func _on_Leave_pressed():
	var chr = GameData.get_entity("christy")
	if chr != null:
		chr.side_hustle_seen += 1
	_close()


func _on_Talk_pressed():
	var chr = GameData.get_entity("christy")
	if chr != null:
		chr.side_hustle_seen += 1
	_close()
	DialogueManager._start_dialogue("christy_side_hustle_talk")
