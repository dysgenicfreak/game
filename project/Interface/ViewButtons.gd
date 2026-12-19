extends HBoxContainer

var view_buttons = []
var views = []
var view_names = [
	" Map", 
	" Profile", 
	" Shop", 
	" Rewards", 
	" Settings", 
]


func _ready() -> void :
	view_buttons.append($LobbyButton)
	view_buttons.append($ProfileButton)

	view_buttons.append($RewardsButton)

	
	
	views.append(get_parent().find_node("Map"))
	views.append(get_parent().find_node("ProfileView"))

	views.append(get_parent().find_node("RewardsView"))


	



