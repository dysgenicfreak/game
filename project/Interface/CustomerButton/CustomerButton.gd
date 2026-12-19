extends TextureRect

func _ready():
	visible = false

func render(customer: Customer):
	
	$VBoxContainer / Name.text = customer.customer_name
	$VBoxContainer / WealthLabel.update_value(customer.wealth)
	$VBoxContainer / DesireLabel.update_value(customer.horniness)
	$VBoxContainer / Physiquelabel.update_value(customer.body_type())
	
	
	$VBoxContainer / ActionsContainer.update_labels(customer.actions_strings())
	
func popup():
	visible = true
	$AnimationPlayer.play("popup")
