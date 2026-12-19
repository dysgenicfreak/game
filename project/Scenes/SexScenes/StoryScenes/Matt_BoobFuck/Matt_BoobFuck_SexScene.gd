extends "res://Scenes/SexScenes/Common/SexScene.gd"

onready var cum_stains = $"Characters/PlayerBody/HeadContorller/Head/Cumstains/AnimationPlayer"
onready var cum_particle = $Characters / MattLegs / Dick / CummingParticle

func _ready() -> void :
	_on_AutoButton_pressed()


func set_sex_state(index: int):
	match index:
		0:
			$AnimationPlayer.playback_speed = 1
			$AnimationPlayer.play("boob_fuck_1")
			cum_stains.play("fadein", - 1, 0)
			cum_particle.emitting = false
			pass
			
		1:
			$AnimationPlayer.playback_speed = 1
			$AnimationPlayer.play("boob_fuck_2", 1)
			cum_stains.play("fadein", - 1, 0)
			cum_particle.emitting = false
			pass
			
		2:
			$AnimationPlayer.playback_speed = 1
			$AnimationPlayer.play("boob_fuck_3", 1)
			cum_stains.play("fadein", - 1, 0)
			cum_particle.emitting = false
			pass
			
		3:
			cum_particle.emitting = false
			cum_stains.play("fadein", - 1, 1)
			$AnimationPlayer.playback_speed = 1
			$AnimationPlayer.play("boob_fuck_3", 1)
			yield(get_tree().create_timer(2), "timeout")
			cum_particle.emitting = true
			$AnimationPlayer.playback_speed = 1
			$AnimationPlayer.play("cumming")
			yield(get_tree().create_timer(5), "timeout")
			cum_particle.emitting = false
			$AnimationPlayer.playback_speed = 0.5
			$AnimationPlayer.play("boob_fuck_1", 1)
			pass



func _on_AutoButton_pressed() -> void :
	$AutoPlayer.play("auto")
	$SettingsPanel / VBoxContainer / AutoButton.pressed = true


func _on_skip_Button_pressed() -> void :
	end_scene()


func _on_State0_pressed() -> void :
	set_sex_state(0)
	$AutoPlayer.stop()


func _on_State1_pressed() -> void :
	set_sex_state(1)
	$AutoPlayer.stop()


func _on_State2_pressed() -> void :
	set_sex_state(2)
	$AutoPlayer.stop()


func _on_State3_pressed() -> void :
	set_sex_state(3)
	$AutoPlayer.stop()
