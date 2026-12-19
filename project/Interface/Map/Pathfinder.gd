extends Node2D

var speed: = 400.0
var path: PoolVector2Array setget set_path
var is_moving: = false

func _ready() -> void :
	activate(false)


func _process(delta: float) -> void :
	var pl = GameData.get_entity("player")
	if pl != null:
		speed = 200 if pl.has_effect(Effects.ID.DRUNK) else 400
	var move_distance = speed * delta
	move_along_path(move_distance)


func move_along_path(distance: float) -> void :
	var start_pos: = position
	
	for i in range(path.size()):
		var distance_to_next = start_pos.distance_to(path[0])
		if (distance <= distance_to_next and distance >= 0.0):
			position = start_pos.linear_interpolate(path[0], distance / distance_to_next)
			is_moving = true
			break
		elif distance < 0.0:
			is_moving = false
			position = path[0]
			activate(false)
			break
			
		start_pos = path[0]
		path.remove(0)


func set_path(val: PoolVector2Array):
	path = val
	if val.size() == 0:
		return
	activate(true)


func activate(moving: bool) -> void :
	is_moving = moving
	set_process(moving)


func is_moving() -> bool:
	return is_moving
