extends TextureRect


var owned = false

func _ready():
	render()

func render(vis = false):
	owned = vis
	modulate.a = 1 if owned else 0.5
