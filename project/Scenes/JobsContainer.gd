extends CenterContainer


var button = preload("res://Interface/CustomerButton/CustomerButton.tscn")



func _ready():
	pass
	

func generate_jobs():
	var jobs = 4
	
	$VBoxContainer / JobsLabel.text = str(jobs) + " Jobs Available"
	
	for _i in range(jobs):
		
		randomize()
		var customer = Customer.new()
		customer.generate(Player.xp)
		
		
		var b = button.instance()
		$VBoxContainer / Container.add_child(b)
		b.render(customer)
		b.popup()


func _on_Timer_timeout():
	generate_jobs()
	pass
