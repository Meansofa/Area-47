extends TileMapLayer
#Note this is not the "chest" script. it is a built in script so you have to check chest.tscn
func _ready():
	await get_tree().process_frame
	if int(get_parent().name) == 1:
		assign_key_to_random_chest()

func assign_key_to_random_chest():
	print("Choosing Chest for: ", get_parent().name)
	var chest_group = get_tree().get_nodes_in_group("Chest")
	var chests : Array
	
	for chest in chest_group:
		# Only keep the ones that belong to THIS TileMapLayer
		if chest.get_parent() == self:
			chests.append(chest)
			#chest.has_key = false # Reset all chests
			chest.reset() # Reset all chests
	
	if chests.is_empty():
		return
	#print("ROOM: ", get_parent().name)
	#print("Chests: ", chests.size())
	
	# Pick one random chest
	var chosen = chests[randi() % chests.size()]
	chosen.has_key = true
	#print("Key assigned to: ", chosen.name)
