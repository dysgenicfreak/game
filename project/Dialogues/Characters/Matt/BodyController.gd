extends Node2D


func set_skin(pose: String):
	match (pose):
		"idle":
			$BackArm.set_skin("idle")
			$FrontArm.set_skin("idle")
			$Camera.set_skin("idle")
			$Pants.set_skin("normal")
			$Dick.set_skin("off")
			pass
			
		"wave":
			$BackArm.set_skin("wave")
			$FrontArm.set_skin("idle")
			$Camera.set_skin("idle")
			$Pants.set_skin("normal")
			$Dick.set_skin("off")
			print("waving now")
			
		"complain":
			$BackArm.set_skin("complain")
			$FrontArm.set_skin("idle")
			$Camera.set_skin("idle")
			$Pants.set_skin("normal")
			$Dick.set_skin("off")
			pass
			
		"point_back":
			$BackArm.set_skin("thumb_back")
			$FrontArm.set_skin("idle")
			$Camera.set_skin("idle")
			$Pants.set_skin("normal")
			$Dick.set_skin("off")
			pass
		
		"scratch_head":
			$BackArm.set_skin("behind_head")
			$FrontArm.set_skin("idle")
			$Camera.set_skin("idle")
			$Pants.set_skin("normal")
			$Dick.set_skin("off")
			pass
		
		"taking_picture":
			$BackArm.set_skin("taking_picture")
			$FrontArm.set_skin("taking_picture")
			$Camera.set_skin("taking_picture")
			$Pants.set_skin("normal")
			$Dick.set_skin("off")
			pass
