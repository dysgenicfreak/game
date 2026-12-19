"""
A simple class used to control the time and stages of 
Sex Acts
"""

extends Node
class_name SexTimer

signal progress_increased


var timers = []
var positions: = 0
var current_index: = 0
var caller: Node

func build(_caller: Node, _timers: PoolRealArray) -> void :
	"""
	Initiate the object
	"""
	self.timers = _timers
	self.positions = _timers.size() - 1
	self.caller = _caller


func start() -> void :
	"""
	Start the tiemrs
	"""
	current_index = 0
		
	for i in range(positions):
		yield(self.caller.get_tree().create_timer(timers[i]), "timeout")
		current_index += 1
		emit_signal("progress_increased")



func get_current_index() -> int:
	return current_index
