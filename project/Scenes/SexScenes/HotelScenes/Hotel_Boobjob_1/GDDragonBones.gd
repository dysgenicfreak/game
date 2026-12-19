extends GDDragonBones

var skin_slots = [
	"front_hand", "front_arm2", "front_arm1", "ear", 
	"front_boob", "eye_line_slot", "head", "back_hand", 
	"back_boob", "female_body", 
]

var hair_slots = [
	"hair2_slot", "hair1_slot", "hair-1_slot", "hair-2_slot", "brow_slot"
]

var eyes_slots = [
	"pupil_1", 
	"pupil_2", 
]

var male_skin_slots = [
	"male_body", "dick", 
]

func _ready():
	fade_animation("idle", 0, - 1, 1, "grp1")
	yield(get_tree(), "idle_frame")
	
	customize()
	blink()
	


func customize():
	var slots = get_armature().get_slots()
	
	
	for slot in slots:
		var s = get_armature().get_slot(slot) as GDSlot
		
		
		if slot in skin_slots:
			var c = Player.character.get_skin_color()
			set_slot_display_color_multiplier(slot, c)
			if slot == "eye_line_slot":
				var ind = Player.character.get_eye_style()
				set_slot_by_item_name(slot, str(ind + 1))
			continue
		
		
		if slot in eyes_slots:
			var c = Player.character.get_eye_color()
			s.set_display_color_multiplier(c)
			continue
		
		
		if slot in ["mouth", "mouth_wrapped"]:
			var c = Player.character.get_mouth_color()
			set_slot_display_color_multiplier(slot, c)
			continue
		
		
		if slot in hair_slots:
			var c = Player.character.get_hair_color() as Color
			var ind = Player.character.get_hair_style()
			



			set_slot_display_color_multiplier(slot, c)
			if not slot == "brow_slot":
				set_slot_by_item_name(slot, str(ind + 1))
			else:
				var ind2 = Player.character.brow_index
				set_slot_by_item_name(slot, str(ind2 + 1))
			continue
		
		
		
		if slot in male_skin_slots:
			var c = Player.sex_partner.get_skin_color()
			set_slot_display_color_multiplier(slot, c)


func fade_animation(anim: String, time: float, loop: int, layer: = 2, grp = "", fade_mode = GDArmatureDisplay.FadeOut_All):
	get_armature().fade_in(anim, time, loop, layer, grp, fade_mode)
	customize()


func blink():
	var ind = Player.character.get_eye_style()
	set_slot_by_item_name("eye_line_slot", "closed")
	set_slot_by_item_name("eye_white", "empty")
	set_slot_by_item_name("pupil_1", "empty")
	set_slot_by_item_name("pupil_2", "empty")
	
	var t = rand_range(0.15, 0.3)
	yield(get_tree().create_timer(t), "timeout")
	set_slot_by_item_name("eye_line_slot", str(ind + 1))
	set_slot_by_item_name("eye_white", "eye_white")
	set_slot_by_item_name("pupil_1", "pupil")
	set_slot_by_item_name("pupil_2", "pupil")
	
	
	
	
	t = rand_range(0.5, 3)
	yield(get_tree().create_timer(t), "timeout")
	blink()
