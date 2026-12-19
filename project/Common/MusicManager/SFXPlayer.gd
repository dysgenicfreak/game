extends AudioStreamPlayer

var sfx_names = {
	"pop1": "res://Audio/SFX/Pop1.wav", 
	"coinpop": "res://Audio/SFX/CoinDrop2.wav", 
	"ui_close": "res://Audio/SFX/GUI Sound Effects_026.wav", 
	"ui_hit": "res://Audio/SFX/GUI Sound Effects_027.wav", 
	"slide1": "res://Audio/SFX/SFX_Slide1.wav", 
	"slide2": "res://Audio/SFX/SFX_Slide2.wav", 
	"slide3": "res://Audio/SFX/SFX_Slide3.wav", 
}

func play_sfx(name: String):
	if not (name in sfx_names):
		printerr("Trying to play a sound that does not exist")
		print(name)
		return
	stream = load(sfx_names[name])
	play()



func _on_SFXPlayer_finished() -> void :
	queue_free()
