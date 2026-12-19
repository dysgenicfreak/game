tool
extends Tabs


var characters = []
export (NodePath) var characters_container_path
var selected_character: = - 1


func populate():
	var container = get_node(characters_container_path) as Node
	for child in container.get_children():
		child.queue_free()
	
	for c in characters:
		var b = Button.new()
		c = c as GNHCharacter
		b.text = c.character_name
		b.size_flags_horizontal = SIZE_EXPAND_FILL
		container.add_child(b)
		b.connect("pressed", self, "select_character", [c.character_id])


func _on_NewCharacterButton_pressed() -> void :
	var n = GNHCharacter.new()
	n.character_id = randi() % 999999
	characters.append(n)
	populate()
	select_character(n.character_id)


func select_character(id: int):
	selected_character = id
