extends VBoxContainer


export (int) var index
var done: = false

func _ready():
	set_done(done)


func set_done(_done = false):
	done = _done
	var tex_path1 = load("res://Interface/PlayerUI/Phone/GFX/tasks types/task_done.png")
	var tex_path2 = load("res://Interface/PlayerUI/Phone/GFX/tasks types/task_not_done.png")
	
	$ProgressPoint / PanelContainer / Done.texture = tex_path1 if done else tex_path2
	if $ProgressPoint / FirstPipe.modulate.a >= 1:
		$ProgressPoint / FirstPipe.modulate = Color.green if done else Color.white
	
	if $ProgressPoint / SecondPipe.modulate.a >= 1:
		$ProgressPoint / SecondPipe.modulate = Color.green if done else Color.white
