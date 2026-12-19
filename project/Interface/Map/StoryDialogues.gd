extends Node2D


func start_story():
	
	var node_name = "Dialogue" + str(Player.days)
	find_node(node_name).play_dialogue()
	
