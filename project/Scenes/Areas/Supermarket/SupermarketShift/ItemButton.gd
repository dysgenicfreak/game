extends TextureButton

export (int) var item_id
var active = true
onready var start_pos = get_parent().global_position
onready var bag_pos = get_node("../../BagPos")


func _on_ItemButton_pressed() -> void :
	if active:
		active = false
		$AnimationPlayer.play("FadeOut")


func reset():
	get_parent().global_position = start_pos
	active = true
	modulate.a = 1.0


func go_to_basket():
	active = false
	var anim_time = 0.3
	$Tween.interpolate_property(get_parent(), "global_position", start_pos, bag_pos.global_position, anim_time, Tween.TRANS_SINE)
	$Tween.interpolate_property(self, "modulate:a", 1.0, 0.0, anim_time, Tween.TRANS_SINE)
	$Tween.start()
	
	var sound_name = "slide" + str(1 + randi() % 3)
	MusicManager.play_sfx(sound_name)


func _on_Tween_tween_all_completed() -> void :
	get_node("../..").emit_signal("entered_bag")
