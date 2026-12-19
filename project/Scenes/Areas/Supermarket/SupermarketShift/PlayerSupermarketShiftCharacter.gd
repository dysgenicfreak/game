extends Node2D

var flashing = false

func _ready() -> void :
	render_character(Player.character)
	flash_tits()


func render_character(character: CustomCharacter):
	
	$Normal.render_character(character)
	$Flash.render_character(character, false)
	pass



func flash_tits(f = false):
	flashing = f
	$Normal.visible = not flashing
	$Flash.visible = flashing
	if f:
		$Flash / AnimationPlayer.play("bounce")
		yield(get_tree().create_timer(1.3), "timeout")
		flash_tits()
