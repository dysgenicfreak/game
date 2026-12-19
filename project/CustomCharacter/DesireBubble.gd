extends Node2D

onready var item_icon = find_node("DesireIcon")

func _ready() -> void :
	GameData.connect("show_wanteditem", self, "show_wanteditem")

func show_wanteditem():
	
	if Player.wanted_item == - 1:
		return
	
	var item_data = load(GameData.shop_items[str(Player.wanted_item)]) as ShopItem

	item_icon.texture = item_data.icon
	$AnimationPlayer.stop()
	$AnimationPlayer.play("popup")
	
