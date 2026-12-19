extends Area2D

var active: = false


func _ready() -> void :
	visible = false


func interact():
	visible = true
	$AnimationPlayer.play("ambush")
	yield($AnimationPlayer, "animation_finished")
	find_node("Dialogue").play_dialogue()



func _on_Dialogue_deactivate() -> void :
	active = false
