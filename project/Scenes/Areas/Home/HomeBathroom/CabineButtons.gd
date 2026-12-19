extends Node2D

var opened = false


func _ready():
	$MirrorClosed.connect("pressed", self, "open")
	$MirrorOpened.connect("pressed", self, "close")
	render()
	
func render():
	$MirrorClosed.visible = not opened
	$MirrorOpened.visible = opened


func open():
	opened = true
	render()

func close():
	opened = false
	render()
