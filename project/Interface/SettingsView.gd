extends PanelContainer



onready var cnfg_file: = ConfigFile.new()
onready var music_toggle: = find_node("MusicCheckBox")
onready var sfx_toggle: = find_node("SFXCheckBox")
onready var fullscreen_toggle: = find_node("FullscreenCheckBox")
onready var audio_slider: = find_node("VolumeSlider")
onready var music_slider: = find_node("MusicSlider")
onready var sfx_slider: = find_node("SFXSlider")
onready var resolution_checkbox: = find_node("ResCheckBox")



var screen_sizes: PoolVector2Array
var max_size: = 0
var master_volume: = 0.0
var music_volume: = 0.0
var sfx_volume: = 0.0
var use_music: = true
var use_sfx: = true
var use_fullscreen: = true
var screen_resolution: = Vector2.ZERO


onready var res_check_box = find_node("ResCheckBox")

func _ready() -> void :
	
	
	set("z", 1000)
	screen_sizes.append(Vector2(1024, 576))
	screen_sizes.append(Vector2(1152, 648))
	screen_sizes.append(Vector2(1280, 720))
	screen_sizes.append(Vector2(1366, 768))
	screen_sizes.append(Vector2(1600, 900))
	screen_sizes.append(Vector2(1920, 1080))
	
	for i in range(screen_sizes.size()):
		if OS.get_screen_size() > screen_sizes[i]:
			max_size += 1
		
	
	for r in range(max_size + 1):
		var res_string = str(screen_sizes[r][0]) + "x" + str(screen_sizes[r][1])
		res_check_box.add_item(res_string, r)
		
	load_config()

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
		OS.set_window_size(cnfg_file.get_value("video", "resolution", screen_sizes[0]))
		Config.use_music = cnfg_file.get_value("audio", "music", true)
		Config.use_sfx = cnfg_file.get_value("audio", "sfx", true)
		var vol = cnfg_file.get_value("audio", "volume", 0)
		var svol = cnfg_file.get_value("audio", "sfx_volume", 0)
		var mvol = cnfg_file.get_value("audio", "music_volume", - 10)
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), vol)
		
		
		music_toggle.pressed = Config.use_music
		sfx_toggle.pressed = Config.use_sfx
		fullscreen_toggle.pressed = OS.window_fullscreen
		audio_slider.value = vol
		music_slider.value = mvol
		sfx_slider.value = svol
		for r in range(screen_sizes.size()):
			if screen_sizes[r] == OS.window_size:
				resolution_checkbox.selected = r
		
	else:
		print_debug("Could not retrieve the game settings from the config file")
	

func save_config():
	var err = cnfg_file.load(GameData.conf_path)
	if err == OK:
		master_volume = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Master"))
		sfx_volume = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("sfx"))
		music_volume = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("music"))
		cnfg_file.set_value("video", "fullscreen", OS.window_fullscreen)
		cnfg_file.set_value("video", "resolution", OS.window_size)
		cnfg_file.set_value("audio", "music", Config.use_music)
		cnfg_file.set_value("audio", "sfx", Config.use_sfx)
		cnfg_file.set_value("audio", "volume", master_volume)
		cnfg_file.set_value("audio", "sfx_volume", sfx_volume)
		cnfg_file.set_value("audio", "music_volume", music_volume)
		
		
		
		cnfg_file.save(GameData.conf_path)
	pass


func _on_ResCheckBox_item_selected(index: int) -> void :
	OS.set_window_size(screen_sizes[index])
	pass


func _on_FullscreenCheckBox_toggled(button_pressed: bool) -> void :
	OS.window_fullscreen = button_pressed


func _on_MusicCheckBox_toggled(button_pressed: bool) -> void :
	Config.use_music = button_pressed


func _on_SFXCheckBox_toggled(button_pressed: bool) -> void :
	Config.use_sfx = button_pressed


func _on_BackButton_pressed() -> void :
	save_config()
	visible = false


func _on_ResCheckBox_value_changed(value: float) -> void :
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), value)


func _on_MusicSlider_value_changed(value: float) -> void :
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("music"), value)


func _on_SFXSlider_value_changed(value: float) -> void :
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("sfx"), value)
