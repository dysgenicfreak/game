extends Resource
class_name Customer

const MAXPOSES = 4

enum TIER{
	PASSENGER = 0, 
	VIP = 2
}
const skins = [
	
	"#ffe4d5", 
	"#f0c9a9", 
	"#ffdcb3", 
	"#b28a69", 
	"#77503a", 
	]

	
export var customer_name = "Anonymous"

var tier: = 0
var max_poses: = 3
var safe_sex: = false
var sick_chance: = 0.0
var demands = {}
var tip: = false

export var skin_index: = 0


func generate(tier_index: int = - 1):
	
	self.customer_name = generate_customer_name()
	var player_node = Engine.get_main_loop().get_root().get_node_or_null("Player")
	var weights = {}
	if player_node != null:
		weights = player_node.partner_weights
	self.skin_index = pick_skin_index(weights)
	self.tip = true if randi() % 2 == 0 else false
	
	"""
	a female has a chance of catching std by 60% to 90% from males
	we create a tier 0 1 and 2 
	tier 0 is very low 0 - 5 
	tier 1 is average  6 - 8
	tier 3 is extreate  9 - 10
	"""
	var std_tier_rank = randi() % 10 + 1
	var std_tier_index = 0
	if std_tier_rank > 5:
		std_tier_index = 1
	elif std_tier_rank > 8:
		std_tier_index = 2
	
	var base_chance = [0, 20, 50]
	var max_chance = [8, 50, 90]
	self.sick_chance = ceil(rand_range(base_chance[std_tier_index], max_chance[std_tier_index]))
	
	if tier_index < 0:
		
		self.tier = randi() % TIER.size()
	else:
		self.tier = tier_index
	
	generate_demands()

func generate_demands(custom_list = null):
	
	
	self.demands = {}
	randomize()
	var min_poses = SexPosition.ID.size()

	
	
	var tier_poses = 1
	self.max_poses = min(tier_poses, min_poses)
	var wanted_poses_ids = []
	var all_poses = SexPosition.ID.values()
	var pl = GameData.get_entity("player")
	if pl != null:
		
		var temp_list = []
		for pos in all_poses:
			var p_d = load(SexPosition.get_position_data(pos)) as SexPosition
			if p_d.position_min_tier <= tier + 1:
				temp_list.append(pos)
		all_poses = []
		all_poses = temp_list
		pass
	if custom_list != null:
		all_poses = custom_list
	
	while wanted_poses_ids.size() < self.max_poses:
		
		var rand_index = randi() % all_poses.size()
		if not (rand_index in wanted_poses_ids):
			wanted_poses_ids.append(rand_index)
	
	
	var types = []
	var tags = []
	for pos in wanted_poses_ids:
		var pos_data = load(SexPosition.get_position_data(pos)) as SexPosition
		
		var pos_type = SexPosition.get_type_name(pos_data.position_type)
		types.append(pos_type)
		
		for tag in pos_data.position_tags:
			var tag_string = SexPosition.get_tag_name(tag)
			if not (tag_string in tags):
				tags.append(tag_string)
	
	
	self.demands["types"] = types
	self.demands["tags"] = tags


static func pick_skin_index(weights: Dictionary) -> int:
	var tone_weights = []
	var total = 0.0
	for i in range(skins.size()):
		var key = str(i)
		var weight = 1.0
		if weights.has(key):
			weight = float(weights[key])
		if weight < 0.0:
			weight = 0.0
		tone_weights.append(weight)
		total += weight
	if total <= 0.0:
		return randi() % skins.size()
	var choice = randf() * total
	var cumulative = 0.0
	for i in range(tone_weights.size()):
		cumulative += tone_weights[i]
		if choice < cumulative:
			return i
	return tone_weights.size() - 1


func get_skin_color():
	return skins[self.skin_index]


func generate_customer_name():
	var i = randi() % GameData.customer_names.size()
	return GameData.customer_names[i]


func export_data() -> Dictionary:
	var data = {}
	data["name"] = self.customer_name
	data["tier"] = self.tier
	data["skin_index"] = self.skin_index
	data["demands"] = self.demands
	data["max_poses"] = self.max_poses
	data["sick_chance"] = self.sick_chance
	data["safe_sex"] = self.safe_sex
	data["tip"] = self.tip
	return data


func build_data(data):
	generate(0)
	self.customer_name = GameData.read_dict(data, "name", customer_name)
	self.tier = GameData.read_dict(data, "tier", tier)
	self.skin_index = GameData.read_dict(data, "skin_index", skin_index)
	self.demands = GameData.read_dict(data, "demands", demands)
	self.max_poses = GameData.read_dict(data, "max_poses", max_poses)
	self.sick_chance = GameData.read_dict(data, "sick_chance", sick_chance)
	self.safe_sex = GameData.read_dict(data, "safe_sex", safe_sex)
	self.tip = GameData.read_dict(data, "tip", safe_sex)


func display_data():
	print("Customer name : " + str(self.customer_name))
	
	print(self.demands)
