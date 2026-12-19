extends Node2D

onready var character = $Pathwalker
onready var line = $Line2D
onready var nav = $Navigation2D
onready var manager = get_parent()
var can_move: = true


func _ready() -> void :
	
	init()

func init():
	if (manager.ambushed):
		print("Player was ambushed")
		character.global_position = Player.last_ambush_position
		can_move = false
		yield(get_tree().create_timer(1), "timeout")
		find_path(manager.goto_area)
		Player.auto_continue_walking = false
		manager.intentional = true
	else:
		character.global_position = find_location_point(manager.goto_area)
		can_move = true

func find_location_point(i: int) -> Vector2:
	for child in get_tree().get_nodes_in_group("area_point"):
		if child.point_id == i:
			return child.global_position
			
	return Vector2.ZERO


func find_path(index: int):
	if not can_move:
		return

	GameData.player_moving = true
	var target_pos = find_location_point(index)
	var new_path = nav.get_simple_path(character.global_position, target_pos)
	line.points = new_path
	character.path = new_path
	can_move = false
	
	
	randomize_ambush()


func randomize_ambush():
	randomize()
	for node in get_tree().get_nodes_in_group("ambush"):
		node.active = randi() % 3 == 0 if not Player.ambushed_today else false
		node.visible = false








	

func _on_Pathwalker_area_entered(body: Area2D) -> void :
	if "area_body" in body.get_groups():
		GameData.player_moving = false
		if manager.intentional:
			can_move = true
			manager.change_area()
			GameData.save_game()












		







