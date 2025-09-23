extends Node2D

func reset_room():
	await get_tree().process_frame
	#print(self.name, ": get_children(): ", get_children())
	print(self.name, ": reset")
	get_node("Chests").assign_key_to_random_chest()
