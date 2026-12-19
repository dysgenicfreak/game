extends Node

var current_music: String
var current_music_name: String
export (PackedScene) var sfx_player
onready var first_player = $AudioStreamPlayer1
onready var second_player = $AudioStreamPlayer2
onready var main_player = first_player

var music_list = {
	"main_theme": "res://Audio/Music/Twin Musicom - Tom Perry.ogg", 
	"fight_theme": "res://Audio/Music/Twin Musicom - Training in the Fire.ogg", 
	"day_theme": "res://Audio/Music/music_day_loop_0_7.ogg", 
	"night_theme": "res://Audio/Music/music_night_theme.ogg", 
	"sad_theme": "res://Audio/Music/music_sad_theme..ogg", 
	"sexy1_theme": "res://Audio/Music/music_sexy_1_theme.ogg", 
	"battle_theme": "res://Audio/Music/music_battle_theme.ogg", 
	"mandy_theme_1": "res://Audio/Music/music_mandy_theme_1.wav", 
	"mandy_theme_2": "res://Audio/Music/music_mandy_theme_2.wav", 
}

var music_loop_offset = {
	"day_theme": 7, 
}

var sfx_list = {
	"slide1": "res://Audio/SFX/SFX_Slide1.wav", 
	"slide2": "res://Audio/SFX/SFX_Slide2.wav", 
	"slide3": "res://Audio/SFX/SFX_Slide3.wav", 
}
	

func start():
	current_music_name = "day_theme"
	current_music = music_list[current_music_name]
	

func change_music(music_name: String) -> void :
	if music_name == "":
		breakpoint
		return
	if not (music_name in music_list):
		printerr("Trying to play a music that is not the list")
		print(music_name)
		breakpoint
		return
	if current_music == music_list[music_name]:
		return
	current_music = music_list[music_name]
	current_music_name = music_name
	
	
	main_player = first_player if (main_player == second_player) else second_player
	play_music()
	
	var fade_time = 1
	if not (main_player == first_player):
		$Tween.interpolate_property(first_player, "volume_db", 0, - 80, fade_time)
		$Tween.interpolate_property(second_player, "volume_db", - 80, 0, fade_time)
	else:
		$Tween.interpolate_property(second_player, "volume_db", 0, - 80, fade_time)
		$Tween.interpolate_property(first_player, "volume_db", - 80, 0, fade_time)
	
	$Tween.start()
	


func play_music():
	main_player.stream = load(current_music)
	main_player.play()


func play_sfx(name: String):
	
	var sfx = sfx_player.instance()
	
	
	add_child(sfx)
	sfx.play_sfx(name)


		
