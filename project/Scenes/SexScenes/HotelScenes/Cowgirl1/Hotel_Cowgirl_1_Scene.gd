extends SexScene

onready var cumming_partilce = $Characters / PlayerWaist / Holder / CrotchNormal / pussy / PussyFucked / CummingParticle
onready var cum_stais = $Characters / GuyLegs / Dick / Dick / CumStains / AnimationPlayer


func _ready() -> void :
	
	_on_AutoButton_pressed()


func set_sex_state(index: int):
	match index:
		0:
			
			$AnimationPlayer.playback_speed = 1
			$AnimationPlayer.play("pussy_fuck_1", 1)
			cumming_partilce.emitting = false
			cum_stais.play("fadein", 0, 0)
			pass
	
		1:
			
			$AnimationPlayer.playback_speed = 1
			$AnimationPlayer.play("pussy_fuck_2", 1)
			cumming_partilce.emitting = false
			cum_stais.play("fadein", 0, 0)
			pass
			
		2:
			
			$AnimationPlayer.playback_speed = 2
			$AnimationPlayer.play("pussy_fuck_2", 1)
			cumming_partilce.emitting = false
			cum_stais.play("fadein", 0, 0)
			pass
		
		3:
			
			$AnimationPlayer.playback_speed = 2
			$AnimationPlayer.play("pussy_fuck_3", 1)
			cumming_partilce.emitting = false
			cum_stais.play("fadein", 0, 0)
			pass
		
		4:
			
			$AnimationPlayer.playback_speed = 0.5
			$AnimationPlayer.play("cumming", 0.5)
			cumming_partilce.emitting = true
			yield(get_tree().create_timer(5), "timeout")
			
			
			cum_stais.play("fadein")
			$AnimationPlayer.play("pussy_fuck_2", 3)
			cumming_partilce.emitting = false
			yield(get_tree().create_timer(3), "timeout")
			$AnimationPlayer.playback_speed = 0.3
			$AnimationPlayer.play("pussy_fuck_2", 1)
			pass


func _on_skip_Button_pressed() -> void :
	end_scene()


func _on_PussyState0_pressed() -> void :
	set_sex_state(0)
	$AutoPlayer.stop()


func _on_PussyState2_pressed() -> void :
	set_sex_state(2)
	$AutoPlayer.stop()


func _on_PussyState1_pressed() -> void :
	set_sex_state(1)
	$AutoPlayer.stop()


func _on_PussyState3_pressed() -> void :
	set_sex_state(3)
	$AutoPlayer.stop()


func _on_PussyState4_pressed() -> void :
	set_sex_state(4)
	$AutoPlayer.stop()



func _on_AutoButton_pressed() -> void :
	$AutoPlayer.play("auto")
	$SettingsPanel / VBoxContainer / AutoButton.pressed = true


func _on_AnimationPlayer_animation_finished(anim_name: String) -> void :
	if anim_name == "fadein":
		cum_stais.play("dynamic")
