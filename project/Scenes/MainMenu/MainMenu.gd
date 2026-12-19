extends PanelContainer

enum Menus{
	Main = 0, 
	Campaign = 1, 
}

onready var donation_screen = find_node("DonationScreen")
var current_menu = Menus.Main
var previous_menu = null

var menus = []



func _ready() -> void :
	
	DialogueManager.end_dialogue()
	donation_screen.visible = false
	menus.append(find_node("MainMenu"))
	menus.append($CampaignScreen)
	
	
	go_to_menu(Menus.Main)
	
	MusicManager.start()
	MusicManager.play_music()
	

func go_to_menu(new_menu):
	previous_menu = current_menu
	current_menu = new_menu
	
	
	update_view()

func update_view():
	for m in menus:
		m.visible = false
	
	menus[current_menu].visible = true


func _on_NewGameButton_pressed() -> void :
	go_to_menu(Menus.Campaign)
	$CampaignScreen.new_game = true
	MusicManager.play_sfx("ui_hit")


func _on_ContinueButton_pressed() -> void :
	go_to_menu(Menus.Campaign)
	$CampaignScreen.new_game = false
	MusicManager.play_sfx("ui_hit")


func _on_CampaignScreen_back_button_pressed() -> void :
	go_to_menu(Menus.Main)
	MusicManager.play_sfx("ui_hit")


func _on_QuitButton_pressed() -> void :
	
	get_tree().quit()
	


func _on_OptionsButton_pressed() -> void :
	$SettingsView.visible = true
	MusicManager.play_sfx("ui_hit")


func _on_DonateButton_pressed() -> void :
	donation_screen.visible = true
	MusicManager.play_sfx("ui_hit")


func _on_CreditsButton_pressed() -> void :
	$CreditsScreen.visible = true


func _on_GalleryButton_pressed():
	CanvasGallery.get_node("GalleryScreen").visible = true
