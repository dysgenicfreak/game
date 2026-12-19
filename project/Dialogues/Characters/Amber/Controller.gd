extends Node2D

func set_skin(pose: String):
	match (pose):
		"idle":
			set_body(pose)
			$idle / Face.set_skin("idle")
			$idle / Body / Boobs.set_skin("idle")
			$idle / FrontArm.set_skin("idle")
			$idle / BackArm.set_skin("idle")
			pass
		
		"bendover":
			set_body(pose)
			pass
		
		"hold_plant":
			set_body("idle")
			$idle / Body / Boobs.set_skin("hold_plant")
			$idle / Face.set_skin("idle")
			$idle / FrontArm.set_skin("hold_plant")
			$idle / BackArm.set_skin("hold_plant")
			


func set_body(body: String):
	for child in get_children():
		child.visible = false
	
	get_node(body).visible = true
