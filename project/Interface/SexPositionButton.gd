extends PanelContainer

onready var pos_icon = find_node("PositionIcon")
onready var pos_name = find_node("PositionnName")
onready var pos_tags = find_node("TagsContaienr")
onready var buy_btn = find_node("Buy_Price")
onready var owned_label = find_node("OwnedLabel")


export var position_id = "1"
var colors = ["#3e3e53", "#21212c"]
var min_rating: = 0
var price: = 0
var show_only = false


func _ready() -> void :
	render(position_id)


func render(pos_id: String):
	position_id = pos_id
	var pos_data = load(GameData.POSITIONS_DATA[position_id]) as SexPosition
	
	
	pos_icon.texture = pos_data.icon
	pos_name.text = pos_data.position_label
	pos_tags.text = ""
	for tag in pos_data.position_category:
		pos_tags.text += pos_data.cat_names[tag] + ", "
	
	
	
	price = pos_data.price
	find_node("PricleLabel").text = str(pos_data.price) + "$"
	min_rating = pos_data.min_rating
	find_node("MinRatingLabel").text = "Rating : " + str(pos_data.min_rating)
	
	
	var owned = position_id in Player.positions.owned_positions
	owned_label.visible = owned
	buy_btn.visible = not owned
	self_modulate = Color(colors[0 if not owned else 1])
	
	
	if show_only:
		find_node("PurchaseInfo").visible = false
	
	
func _on_BuyButton_pressed() -> void :
	
	if Player.rating < min_rating:
		OkayDialgue.render("Error", "Your rating is too low!")
		yield(OkayDialgue, "result_done")
		return
		
	if Player.money < price:
		OkayDialgue.render("Error", "You do not have enough money!")
		yield(OkayDialgue, "result_done")
		return
	
	
	if Player.positions.add_position(position_id):
		Player.money -= price
		GameData.emit_signal("update_counters")
		MusicManager.play_sfx("coinpop")
		
		GameData.save_game()
		
		for part in get_tree().get_nodes_in_group("player_sex_books"):
			part.render()
	else:
		OkayDialgue.render("Error", "You already have this position!")
		yield(OkayDialgue, "result_done")

	
	var p = get_parent()
	if (p.has_method("render")):
		p.render()
