extends PanelContainer

signal close_catalogue

var current_page: = 0
var max_pages = SexPosition.ID.values().size()


func _ready():
	render()


func render():
	
	var ind = SexPosition.ID.values()[current_page]
	var data = load(SexPosition.get_position_data(ind)) as SexPosition
	
	
	$VBoxContainer / HB / Page / Vbox / Name.text = data.display_name
	
	
	var tag_str = []
	for tag in data.position_tags:
		var tn = SexPosition.get_tag_name(tag)
		tag_str.append(tn)
	
	$VBoxContainer / HB / Page / Vbox / Tags.text = "Tags : " + arr_join(tag_str, ", ")
	
	$VBoxContainer / HB / Page / Vbox / Fitness.text = "Required Fitness : " + str(data.min_fitness)
	$VBoxContainer / HB / Page / Vbox / PositionThumbnail.texture = data.position_thumbnail
	
	
	var mag = data.magazine_icon
	if mag == null:
		$VBoxContainer / HB / Page / Vbox / Magazine.text = ""
	else:
		$VBoxContainer / HB / Page / Vbox / Magazine.text = "Magazine :"
		
	$VBoxContainer / HB / Page / Vbox / MagazineIcon.texture = mag
	
	$VBoxContainer / PageNumber.text = str(current_page + 1) + "/" + str(max_pages)
	
	

func _on_PrevButton_pressed():
	if current_page > 0:
		current_page -= 1
		render()


func _on_NextButton_pressed():
	if current_page < max_pages - 1:
		current_page += 1
		render()


func _on_BackButton_pressed():
	emit_signal("close_catalogue")


func arr_join(arr, separator = ""):
	var output = "";
	for s in arr:
		output += str(s) + separator
	output = output.left(output.length() - separator.length())
	return output
