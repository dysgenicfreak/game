extends Container

onready var cnfg_file: = ConfigFile.new()


func _ready():
	$BeforePlay.visible = false
	DialogicSingleton.init(true)

func _on_AcceptButton_pressed() -> void :
	$BeforePlay.visible = true
	


func _on_NoButton_pressed() -> void :
	
	get_tree().quit()
	

func load_config():
	var file = File.new()
	if not file.file_exists(GameData.conf_path):
		var write_err = file.open(GameData.conf_path, File.WRITE)
		if write_err == OK:
			file.close()
		else:
			print("WARNING: could not create settings file " + GameData.conf_path + " (error " + str(write_err) + ")")
	var err = cnfg_file.load(GameData.conf_path)
	if err == OK:
		
		
		OS.window_fullscreen = cnfg_file.get_value("video", "fullscreen", false)
		OS.set_window_size(cnfg_file.get_value("video", "resolution", Vector2(1024, 576)))
		Config.use_music = cnfg_file.get_value("audio", "music", true)
		Config.use_sfx = cnfg_file.get_value("audio", "sfx", true)
		var vol = cnfg_file.get_value("audio", "volume", 0)
		var svol = cnfg_file.get_value("audio", "sfx_volume", 0)
		var mvol = cnfg_file.get_value("audio", "music_volume", - 10)
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), vol)


func recover_previous_data():
	var user_path = "user://"
	
	for file_name in GameData.saved_files:
		restore_file(file_name)
	

func file_exists_at(file_name, path):
	var dir = Directory.new()

	var err = dir.open(path)
	if err == OK:
		return dir.file_exists(file_name)
	else:
		return false

func restore_file(file_name):
	var dir = Directory.new()
	
	var user_path = "user://"
	dir.open(user_path)
	var abs_path = dir.get_current_dir()
	var old_path = (abs_path as String).split("/")
	print(abs_path + file_name)
	print(old_path)
	
	


func _on_OkayButton_pressed():
	get_tree().change_scene("res://Scenes/MainMenu/MainMenu.tscn")
