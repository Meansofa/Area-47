extends Node2D

func huh():
	#print(self.name, ": get_children(): ", get_children())
	print(self.name, ": reset")
	get_node("Chests").assign_key_to_random_chest()
