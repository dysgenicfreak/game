extends Node2D


func set_skin(pose: String):
	match (pose):
		"idle":
			$FrontArm.set_skin("idle")
			$Face.set_skin("idle")
			$Body.set_skin("idle")
		
		"shirtless":
			$FrontArm.set_skin("idle")
			$Face.set_skin("idle")
			$Body.set_skin("shirtless")
